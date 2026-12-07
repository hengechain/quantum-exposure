# Quantum-exposed bitcoin

How much bitcoin sits behind a public key that is already visible on the blockchain.

**Status: preliminary.** First run, December 5, 2026 (data to block 978,933). A corrected run, with a
month-by-month history, is planned for January 2027. Results: https://hengechain.org/exposure/study/

"Exposed" means a large future quantum computer would have what it needs to attack the key. No quantum
computer can do this today, and nobody knows when one will.

Others measured this first, and this work builds on theirs: Deloitte (Barmes, Bosch, Haalstra),
Project Eleven, Glassnode, Chaincode Labs and Mark Erhardt. See [METHOD.md](METHOD.md).

## Files
- `exposure-preliminary.sql`: the query behind the current preliminary figures. Aggregates only.
- `results/preliminary-2026-12-05.md` and `.csv`: its output, by category and year the key became public.
  Totals only: no addresses.
- `exposure.sql`: the corrected query, by month, category and year the key became public. So far run only on
  2009-2010 data.
- `p2pk-keys.sql`: keys that were paid to directly (P2PK), used by the
  [address checker](https://hengechain.org/exposure/).
- `METHOD.md`: rules, corrections, checks and limits.
- `LICENSE`, `LICENSE-CC-BY-4.0.txt`: see below.

## Run it
Preliminary figures: `bq query --use_legacy_sql=false --max_rows=1000 < exposure-preliminary.sql` (about 550 GB).
It has no end block, so a run today includes newer blocks.

Corrected query:
You need a Google account and the free BigQuery sandbox (no card). The data is Google's public
`bigquery-public-data.crypto_bitcoin` dataset. A full run of the corrected query reads about 660 GB of the free 1 TB a month,
so check the size with `--dry_run` first.

```
bq query --use_legacy_sql=false --max_rows=100000 --format=json \
  --parameter=end_block:INT64:<last block> \
  --parameter=prune_before:TIMESTAMP:'<a date just after that block> 00:00:00+00' < exposure.sql
```

Each row is a change during one month. Add the rows up to any month to get the picture at its end.

## License
- The SQL files (`*.sql`) are under the MIT License: see `LICENSE`.
- The results (`results/`), `METHOD.md`, this README and the write-up at https://hengechain.org/exposure/study/
  are under Creative Commons Attribution 4.0 International (CC BY 4.0): see `LICENSE-CC-BY-4.0.txt`.

## How to cite
Henge, Bitcoin quantum exposure study, preliminary, December 2026. https://hengechain.org/exposure/study/

Queries and results: https://github.com/hengechain/quantum-exposure

Found a mistake? Please open an issue. Never post a private key or seed phrase anywhere.
