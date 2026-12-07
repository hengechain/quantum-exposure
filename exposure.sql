-- how much bitcoin sits behind a public key, month by month. Aggregates only.
-- Parameters: @end_block (last block counted); @prune_before (a date just after that block, only to limit
-- how much data is read).
--   bq query --use_legacy_sql=false --max_rows=100000 --format=json \
--     --parameter=end_block:INT64:<height> --parameter=prune_before:TIMESTAMP:'<date> 00:00:00+00' < exposure.sql
--
-- Output: one row per month, category and year the key became public, giving the CHANGE that month in BTC
-- and in number of addresses. Adding up the changes to any month gives the picture at that month's end.
--
-- Per address: balance = received - spent. "Exposed" = spent from at least once, or the key is public from
-- creation (paid to the key directly, or Taproot). Left out of the categories, but still counted and shown:
-- outputs without exactly one address (bare multisig) and data outputs. The genesis block is not read:
-- its 50 BTC can never move. The two repeated 2010 coinbases are corrected separately (see METHOD.md).
WITH flows AS (
  SELECT a AS address, type, block_timestamp AS ts, value AS received, 0 AS spent
  FROM `bigquery-public-data.crypto_bitcoin.outputs`,
    UNNEST(IF(ARRAY_LENGTH(addresses) = 1 AND type != 'nulldata', addresses, [CONCAT('left out: ', IFNULL(type, 'unknown'))])) AS a
  WHERE block_number BETWEEN 1 AND @end_block AND block_timestamp < @prune_before
  UNION ALL
  SELECT a AS address, type, block_timestamp AS ts, 0 AS received, value AS spent
  FROM `bigquery-public-data.crypto_bitcoin.inputs`,
    UNNEST(IF(ARRAY_LENGTH(addresses) = 1, addresses, [CONCAT('left out: ', IFNULL(type, 'unknown'))])) AS a
  WHERE block_number <= @end_block AND block_timestamp < @prune_before AND value IS NOT NULL),  -- value is empty only for new coins
monthly AS (
  SELECT address, DATE_TRUNC(DATE(ts), MONTH) AS month,
    SUM(received - spent) AS net,
    SUM(IF(type = 'pubkey', received - spent, 0)) AS net_direct,
    MAX(IF(type = 'pubkey', NULL, type)) AS other_type,
    MIN(IF(spent > 0, ts, NULL)) AS spend_ts,
    MIN(IF(type = 'pubkey', ts, NULL)) AS p2pk_ts,
    MIN(IF(received > 0, ts, NULL)) AS received_ts
  FROM flows
  GROUP BY address, month),
running AS (  -- each address as it stood at the end of each month in which something happened to it
  SELECT address, month,
    SUM(net) OVER w AS balance,
    SUM(net_direct) OVER w AS direct,
    MAX(other_type) OVER w AS type,
    MIN(spend_ts) OVER w AS first_spend,
    MIN(p2pk_ts) OVER w AS first_p2pk,
    MIN(received_ts) OVER w AS first_received
  FROM monthly
  WINDOW w AS (PARTITION BY address ORDER BY month ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW)),
state AS (
  SELECT address, month,
    CASE
      WHEN STARTS_WITH(address, 'left out: ') THEN [STRUCT(address AS category, CAST(NULL AS INT64) AS year_key_public, balance AS value, IF(balance != 0, 1, 0) AS n)]
      WHEN balance < 0 THEN [STRUCT('check: negative balance', CAST(NULL AS INT64), balance, IF(balance != 0, 1, 0))]
      WHEN first_p2pk IS NOT NULL THEN [  -- the key is public: split coins paid to the key from coins at its 1... address
        STRUCT('P2PK: paid directly to the key', EXTRACT(YEAR FROM LEAST(first_p2pk, IFNULL(first_spend, first_p2pk))), direct, IF(direct != 0, 1, 0)),
        STRUCT('P2PK keys: other coins at the 1... address', EXTRACT(YEAR FROM LEAST(first_p2pk, IFNULL(first_spend, first_p2pk))), balance - direct, IF(direct = 0 AND balance != 0, 1, 0))]  -- each address counted once
      WHEN type IN ('anchor', 'witness_unknown', 'nonstandard') THEN [STRUCT(CONCAT('no key to break: ', type), CAST(NULL AS INT64), balance, IF(balance != 0, 1, 0))]
      WHEN type = 'witness_v1_taproot' THEN [STRUCT('P2TR: key public since creation', EXTRACT(YEAR FROM first_received), balance, IF(balance != 0, 1, 0))]
      WHEN first_spend IS NOT NULL THEN [STRUCT(CONCAT(IFNULL(type, 'unknown'), ': spent from (exposed)'), EXTRACT(YEAR FROM first_spend), balance, IF(balance != 0, 1, 0))]
      ELSE [STRUCT(CONCAT(IFNULL(type, 'unknown'), ': never spent (hidden)'), CAST(NULL AS INT64), balance, IF(balance != 0, 1, 0))]
    END AS parts
  FROM running),
changed AS (
  SELECT month, parts, LAG(parts) OVER (PARTITION BY address ORDER BY month) AS before
  FROM state),
deltas AS (  -- add what the address holds now, take away what it held before
  SELECT month, d.category, d.year_key_public, d.value, d.n
  FROM changed, UNNEST(ARRAY_CONCAT(
    ARRAY(SELECT AS STRUCT category, year_key_public, value, n FROM UNNEST(parts)),
    ARRAY(SELECT AS STRUCT category, year_key_public, -value AS value, -n AS n FROM UNNEST(before)))) AS d)
SELECT month, category, year_key_public, SUM(value) / 100000000 AS btc_change, SUM(n) AS addresses_change
FROM deltas
GROUP BY month, category, year_key_public
HAVING btc_change != 0 OR addresses_change != 0
ORDER BY month, category, year_key_public
