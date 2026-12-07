# Method

## Preliminary figures: known corrections
From an independent review of `exposure-preliminary.sql`, made without seeing its results.

| What | Effect on the preliminary figures |
|---|---|
| The genesis block's 50 BTC can never move, but is counted | Exposed total 50 BTC too high |
| Two repeated 2010 coinbases are counted twice | Exposed total 100 BTC too high |
| Outputs with no key to break have no group of their own | None on the exposed total (0.5 BTC sits in "hidden") |
| Addresses with a negative computed balance are dropped | Not yet measured; could overstate. None on 2009-2010 test data |
| P2PK addresses include ordinary payments to the same key | Split between types only |
| Some P2PK addresses may be dated too early | By-year figures only; not yet measured |
| No fixed end block | It ran while block 978,933 was the latest |

The corrections that can be sized come to under 0.01% of the exposed total. The rules below describe the
corrected query, `exposure.sql`.

## Rules
- Work per address: balance = received minus spent, followed month by month.
- An address with a balance is **exposed** if it has spent at least once (spending reveals the key), if its
  key was paid to directly (P2PK), or if it is Taproot (the key is in the address). Otherwise it is **hidden**.
- Where a key was paid directly, coins paid to the key and other coins at its 1... address are shown apart.
- Year the key became public: first direct payment or first spend, whichever came first (P2PK); first
  payment (Taproot); first spend (everything else).
- Anchor, unknown-witness and nonstandard outputs have no key to break and are not counted as exposed.
- Outputs without exactly one address (bare multisig) and data outputs are left out, but totalled and shown.
- The genesis block is not read: its 50 BTC can never be spent.

## Repeated coinbases
Blocks 91,842 and 91,880 repeat the coinbase transactions of 91,812 and 91,722. Only one copy of each can be
spent. The extra copies (100 BTC, P2PK) are taken off from November 2010, using this query:

```sql
SELECT a AS address, type, COUNT(*) - 1 AS extra_copies, (SUM(value) - MAX(value)) / 100000000 AS btc_to_remove
FROM `bigquery-public-data.crypto_bitcoin.outputs`, UNNEST(addresses) AS a
WHERE block_timestamp >= '2010-11-01' AND block_timestamp < '2010-12-01'
  AND transaction_hash IN ('d5d27987d2a3dfc724e359870c6644b40e497bdc0589a033220fe15429d88599',
                           'e3bf3d07d4b0375638d5f1db5255fe07ba2c4cb067cd81b84ee974b6585fb468')
GROUP BY transaction_hash, a, type
```

## Checks
- Everything counted and left out, plus the genesis 50 BTC and the 100 BTC lost to the repeats, is compared
  with all bitcoin issued by the end block. The rest should be small: mostly rewards miners never claimed.
- No address may end with a negative balance.
- Earlier months must come out the same from one run to the next.
- On 2009-2010 data the monthly query matched a separate point-in-time calculation.

## Limits (the total is a lower bound)
- One key can sit behind several address formats. If it shows through one, the others are counted hidden.
- Keys revealed off this chain (forked chains, signed messages, shared extended public keys) are not seen.
- Bare multisig keys are public but left out.
- Spending from multisig reveals its keys; an attacker needs enough of them, and scripts may add time locks.
- The dataset is a volunteer-maintained copy of the chain. There is no exact check against every unspent coin.
- Monthly figures use block timestamps, which are only accurate to within a couple of hours.

## Earlier work
- Deloitte: https://www.deloitte.com/nl/en/services/risk-advisory/perspectives/quantum-computers-and-the-bitcoin-blockchain.html
- Project Eleven: https://www.projecteleven.com/
- Glassnode: https://research.glassnode.com/measuring-bitcoins-quantum-exposed-supply/
- Chaincode Labs (with Mark Erhardt's unspent-coin statistics): https://chaincode.com/bitcoin-post-quantum.pdf

## License
This file is under CC BY 4.0 (see `LICENSE-CC-BY-4.0.txt`). The SQL files are under MIT (see `LICENSE`).
