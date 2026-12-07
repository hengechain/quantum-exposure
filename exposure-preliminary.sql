-- PRELIMINARY (first run, December 5, 2026; data to block 978,933). Known corrections: see METHOD.md.
-- BTC and address counts by exposure category and by the year each key became public. Aggregates only.
-- Per address: balance = received - spent; "exposed" = spent from at least once (P2PK and Taproot: from creation).
-- Outputs with more than one address (bare multisig, rare) are left out so no value is counted twice.
WITH recv AS (
  SELECT a AS address,
         LOGICAL_OR(type = 'pubkey') AS p2pk,
         MAX(IF(type = 'pubkey', NULL, type)) AS type,
         SUM(value) AS received,
         MIN(block_timestamp) AS first_seen
  FROM `bigquery-public-data.crypto_bitcoin.outputs`, UNNEST(addresses) AS a
  WHERE ARRAY_LENGTH(addresses) = 1
  GROUP BY a),
spent AS (
  SELECT a AS address, SUM(value) AS spent, MIN(block_timestamp) AS first_spend
  FROM `bigquery-public-data.crypto_bitcoin.inputs`, UNNEST(addresses) AS a
  WHERE ARRAY_LENGTH(addresses) = 1
  GROUP BY a),
bal AS (
  SELECT r.p2pk, r.type, r.first_seen, s.first_spend, r.received - IFNULL(s.spent, 0) AS balance
  FROM recv r LEFT JOIN spent s USING (address))
SELECT
  CASE
    WHEN p2pk THEN 'P2PK: key public since creation'
    WHEN type = 'witness_v1_taproot' THEN 'P2TR: key public since creation'
    WHEN first_spend IS NULL THEN CONCAT(IFNULL(type, 'other'), ': never spent (hidden)')
    ELSE CONCAT(type, ': spent from (exposed)') END AS category,
  EXTRACT(YEAR FROM IF(p2pk OR type = 'witness_v1_taproot', first_seen, COALESCE(first_spend, first_seen))) AS year_key_public,
  COUNT(*) AS addresses,
  SUM(balance) / 100000000 AS btc
FROM bal
WHERE balance > 0
GROUP BY category, year_key_public
ORDER BY category, year_key_public
