-- every address whose public key was paid to directly (P2PK), with the first block it appeared in.
-- The dataset records each P2PK output under the 1... address of its key, so no hashing is needed here.
SELECT a AS address, MIN(block_number) AS first_block
FROM `bigquery-public-data.crypto_bitcoin.outputs`, UNNEST(addresses) AS a
WHERE type = 'pubkey'
GROUP BY a
