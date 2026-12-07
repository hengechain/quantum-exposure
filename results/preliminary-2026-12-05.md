# Preliminary results: Bitcoin exposure by type and year (aggregates only)

Dataset: bigquery-public-data.crypto_bitcoin, to block 978,933 (December 5, 2026). Run 2026-12-06 (UTC). Query: exposure-preliminary.sql. Known corrections: see METHOD.md. BTC rounded to two decimals here; full precision in the CSV. License: CC BY 4.0 (see `LICENSE-CC-BY-4.0.txt`).
"Year" is when the key became public: first spend, or creation for P2PK and Taproot. For never-spent rows it is the year first seen.

Exposed: 7,182,399 BTC at 14,121,767 addresses (35.7% of the BTC counted). Hidden: 12,936,504 BTC.

| Category | Year | Addresses | BTC |
|---|---|---:|---:|
| P2PK (paid to the key directly) | 2009 | 21,423 | 1,072,113.94 |
| P2PK (paid to the key directly) | 2010 | 11,578 | 576,125.41 |
| P2PK (paid to the key directly) | 2011 | 929 | 43,684.25 |
| P2PK (paid to the key directly) | 2012 | 213 | 9,460.01 |
| P2PK (paid to the key directly) | 2013 | 4,553 | 3,051.48 |
| P2PK (paid to the key directly) | 2014 | 157 | 8.87 |
| P2PK (paid to the key directly) | 2015 | 117 | 1.36 |
| P2PK (paid to the key directly) | 2016 | 79 | 1.85 |
| P2PK (paid to the key directly) | 2017 | 18 | 1.06 |
| P2PK (paid to the key directly) | 2018 | 135 | 0.33 |
| P2PK (paid to the key directly) | 2019 | 70 | 1.03 |
| P2PK (paid to the key directly) | 2020 | 117 | 0.30 |
| P2PK (paid to the key directly) | 2021 | 32 | 0.12 |
| P2PK (paid to the key directly) | 2022 | 25 | 0.02 |
| P2PK (paid to the key directly) | 2023 | 12 | 0.00 |
| P2PK (paid to the key directly) | 2024 | 10 | 0.10 |
| P2PK (paid to the key directly) | 2025 | 4 | 0.00 |
| P2PK (paid to the key directly) | 2026 | 21 | 0.01 |
| Taproot (P2TR) | 2019 | 1 | 0.00 |
| Taproot (P2TR) | 2021 | 5,521 | 247.88 |
| Taproot (P2TR) | 2022 | 101,885 | 2,373.64 |
| Taproot (P2TR) | 2023 | 1,212,224 | 7,553.44 |
| Taproot (P2TR) | 2024 | 1,946,366 | 31,053.79 |
| Taproot (P2TR) | 2025 | 1,026,527 | 51,991.81 |
| Taproot (P2TR) | 2026 | 869,646 | 108,090.92 |
| Legacy P2PKH, spent from | 2009 | 4 | 50.01 |
| Legacy P2PKH, spent from | 2010 | 305 | 54,145.06 |
| Legacy P2PKH, spent from | 2011 | 10,341 | 44,379.96 |
| Legacy P2PKH, spent from | 2012 | 195,919 | 42,345.17 |
| Legacy P2PKH, spent from | 2013 | 279,575 | 62,143.20 |
| Legacy P2PKH, spent from | 2014 | 321,131 | 52,813.50 |
| Legacy P2PKH, spent from | 2015 | 363,846 | 32,140.43 |
| Legacy P2PKH, spent from | 2016 | 398,368 | 33,183.13 |
| Legacy P2PKH, spent from | 2017 | 351,845 | 89,073.45 |
| Legacy P2PKH, spent from | 2018 | 292,007 | 111,283.61 |
| Legacy P2PKH, spent from | 2019 | 557,185 | 35,930.48 |
| Legacy P2PKH, spent from | 2020 | 329,811 | 28,705.48 |
| Legacy P2PKH, spent from | 2021 | 249,345 | 27,260.66 |
| Legacy P2PKH, spent from | 2022 | 99,536 | 259,084.84 |
| Legacy P2PKH, spent from | 2023 | 108,620 | 104,635.94 |
| Legacy P2PKH, spent from | 2024 | 102,778 | 41,010.17 |
| Legacy P2PKH, spent from | 2025 | 87,080 | 103,651.96 |
| Legacy P2PKH, spent from | 2026 | 83,426 | 35,950.51 |
| SegWit P2WPKH, spent from | 2017 | 27 | 22.86 |
| SegWit P2WPKH, spent from | 2018 | 730 | 977.66 |
| SegWit P2WPKH, spent from | 2019 | 11,147 | 3,010.22 |
| SegWit P2WPKH, spent from | 2020 | 90,997 | 42,850.19 |
| SegWit P2WPKH, spent from | 2021 | 333,410 | 30,023.66 |
| SegWit P2WPKH, spent from | 2022 | 404,243 | 74,392.12 |
| SegWit P2WPKH, spent from | 2023 | 565,076 | 208,533.20 |
| SegWit P2WPKH, spent from | 2024 | 749,553 | 201,826.19 |
| SegWit P2WPKH, spent from | 2025 | 791,475 | 851,201.41 |
| SegWit P2WPKH, spent from | 2026 | 999,825 | 733,129.70 |
| P2SH, spent from | 2012 | 4 | 0.70 |
| P2SH, spent from | 2013 | 50 | 48.26 |
| P2SH, spent from | 2014 | 1,158 | 154.27 |
| P2SH, spent from | 2015 | 18,774 | 568.56 |
| P2SH, spent from | 2016 | 39,275 | 3,277.08 |
| P2SH, spent from | 2017 | 65,875 | 7,140.10 |
| P2SH, spent from | 2018 | 51,021 | 473,601.35 |
| P2SH, spent from | 2019 | 84,523 | 31,687.77 |
| P2SH, spent from | 2020 | 104,416 | 35,293.78 |
| P2SH, spent from | 2021 | 124,782 | 44,454.04 |
| P2SH, spent from | 2022 | 62,236 | 143,806.81 |
| P2SH, spent from | 2023 | 170,783 | 51,041.67 |
| P2SH, spent from | 2024 | 198,821 | 223,654.62 |
| P2SH, spent from | 2025 | 66,482 | 56,174.87 |
| P2SH, spent from | 2026 | 57,982 | 129,068.17 |
| P2WSH, spent from | 2017 | 8 | 19.81 |
| P2WSH, spent from | 2018 | 77 | 15.90 |
| P2WSH, spent from | 2019 | 205 | 138.40 |
| P2WSH, spent from | 2020 | 657 | 161,232.93 |
| P2WSH, spent from | 2021 | 1,889 | 4,382.48 |
| P2WSH, spent from | 2022 | 1,810 | 219,034.46 |
| P2WSH, spent from | 2023 | 8,323 | 5,261.16 |
| P2WSH, spent from | 2024 | 26,864 | 131,162.08 |
| P2WSH, spent from | 2025 | 23,905 | 169,838.28 |
| P2WSH, spent from | 2026 | 32,578 | 81,825.43 |
| Bare multisig, spent from | 2014 | 1 | 0.00 |
| Legacy P2PKH, never spent | 2009 | 9 | 9,006.17 |
| Legacy P2PKH, never spent | 2010 | 5,549 | 118,713.68 |
| Legacy P2PKH, never spent | 2011 | 386,446 | 313,052.42 |
| Legacy P2PKH, never spent | 2012 | 120,213 | 153,675.60 |
| Legacy P2PKH, never spent | 2013 | 505,418 | 396,281.70 |
| Legacy P2PKH, never spent | 2014 | 561,212 | 223,160.84 |
| Legacy P2PKH, never spent | 2015 | 1,071,820 | 135,083.55 |
| Legacy P2PKH, never spent | 2016 | 1,872,764 | 239,125.52 |
| Legacy P2PKH, never spent | 2017 | 3,119,836 | 516,637.88 |
| Legacy P2PKH, never spent | 2018 | 1,831,482 | 294,979.07 |
| Legacy P2PKH, never spent | 2019 | 1,838,950 | 185,074.19 |
| Legacy P2PKH, never spent | 2020 | 1,601,295 | 116,571.30 |
| Legacy P2PKH, never spent | 2021 | 1,197,060 | 106,180.10 |
| Legacy P2PKH, never spent | 2022 | 492,720 | 90,423.28 |
| Legacy P2PKH, never spent | 2023 | 1,112,519 | 62,009.58 |
| Legacy P2PKH, never spent | 2024 | 517,492 | 109,998.83 |
| Legacy P2PKH, never spent | 2025 | 348,811 | 82,485.58 |
| Legacy P2PKH, never spent | 2026 | 385,369 | 150,826.31 |
| SegWit P2WPKH, never spent | 2017 | 755 | 4,152.24 |
| SegWit P2WPKH, never spent | 2018 | 22,186 | 10,359.06 |
| SegWit P2WPKH, never spent | 2019 | 150,704 | 24,940.07 |
| SegWit P2WPKH, never spent | 2020 | 448,991 | 154,474.10 |
| SegWit P2WPKH, never spent | 2021 | 1,849,686 | 308,414.32 |
| SegWit P2WPKH, never spent | 2022 | 2,481,013 | 472,401.39 |
| SegWit P2WPKH, never spent | 2023 | 2,023,270 | 340,805.56 |
| SegWit P2WPKH, never spent | 2024 | 2,948,904 | 698,035.34 |
| SegWit P2WPKH, never spent | 2025 | 4,313,016 | 2,517,208.50 |
| SegWit P2WPKH, never spent | 2026 | 5,763,642 | 1,666,054.07 |
| P2SH, never spent | 2012 | 185 | 8.90 |
| P2SH, never spent | 2013 | 11,039 | 110.64 |
| P2SH, never spent | 2014 | 7,279 | 2,199.93 |
| P2SH, never spent | 2015 | 70,976 | 1,650.40 |
| P2SH, never spent | 2016 | 63,843 | 2,043.59 |
| P2SH, never spent | 2017 | 324,312 | 79,396.44 |
| P2SH, never spent | 2018 | 368,334 | 127,269.70 |
| P2SH, never spent | 2019 | 515,416 | 199,798.38 |
| P2SH, never spent | 2020 | 524,184 | 152,331.69 |
| P2SH, never spent | 2021 | 972,236 | 228,556.31 |
| P2SH, never spent | 2022 | 528,465 | 106,639.69 |
| P2SH, never spent | 2023 | 435,336 | 96,340.03 |
| P2SH, never spent | 2024 | 389,537 | 307,298.46 |
| P2SH, never spent | 2025 | 349,671 | 477,432.90 |
| P2SH, never spent | 2026 | 383,376 | 674,195.97 |
| P2WSH, never spent | 2017 | 145 | 1.56 |
| P2WSH, never spent | 2018 | 6,254 | 260.58 |
| P2WSH, never spent | 2019 | 8,112 | 1,127.57 |
| P2WSH, never spent | 2020 | 20,747 | 8,409.48 |
| P2WSH, never spent | 2021 | 89,705 | 68,473.41 |
| P2WSH, never spent | 2022 | 69,997 | 11,471.96 |
| P2WSH, never spent | 2023 | 60,268 | 18,649.19 |
| P2WSH, never spent | 2024 | 215,492 | 44,748.07 |
| P2WSH, never spent | 2025 | 262,117 | 137,561.52 |
| P2WSH, never spent | 2026 | 386,383 | 690,396.99 |
| Future SegWit versions, never spent | 2019 | 2 | 0.00 |
| Future SegWit versions, never spent | 2020 | 11 | 0.00 |
| Future SegWit versions, never spent | 2021 | 5 | 0.00 |
| Future SegWit versions, never spent | 2022 | 6 | 0.00 |
| Future SegWit versions, never spent | 2023 | 20 | 0.00 |
| Future SegWit versions, never spent | 2024 | 39 | 0.00 |
| Future SegWit versions, never spent | 2025 | 55,995 | 0.31 |
| Future SegWit versions, never spent | 2026 | 41,475 | 0.23 |
| Bare multisig, never spent | 2013 | 1 | 0.00 |
| Bare multisig, never spent | 2014 | 172 | 0.02 |
| Bare multisig, never spent | 2017 | 6 | 0.02 |
| Bare multisig, never spent | 2020 | 1 | 0.00 |
| Bare multisig, never spent | 2024 | 1 | 0.00 |
