# Explainer 1: Bank reserves vs the Treasury General Account

**Data:** [`data/fed_reserves_vs_tga_weekly_2025-01-01_2026-12-02.csv`](../data/fed_reserves_vs_tga_weekly_2025-01-01_2026-12-02.csv) (101 weekly observations)
**Chart:** [`charts/1_fed_reserves_vs_tga_2026-12-04.png`](../charts/1_fed_reserves_vs_tga_2026-12-04.png)
**Pulled:** Dec 4, 2026, about 8:35 AM CT

![Reserves vs TGA](../charts/1_fed_reserves_vs_tga_2026-12-04.png)

## What the series are

- **Reserve balances (WRESBAL):** deposits that banks hold at Federal Reserve Banks. Weekly average, millions of dollars. Source: Federal Reserve H.4.1, via FRED: https://fred.stlouisfed.org/series/WRESBAL
- **Treasury General Account (WTREGEN):** the U.S. Treasury's operating cash account at the Fed. Weekly average, millions of dollars. Source: Federal Reserve H.4.1, via FRED: https://fred.stlouisfed.org/series/WTREGEN

Both are liabilities on the Fed's balance sheet. When the Treasury's cash balance rises and the rest of the balance sheet stays roughly flat, the cash has to come from somewhere else on the liability side, most directly from bank reserves.

## Worked example: week ended Dec 2, 2026

| Item | Week ended Nov 25, 2026 | Week ended Dec 2, 2026 | Change |
|---|---|---|---|
| Reserve balances (WRESBAL) | 2,963,667 | 2,905,422 | -58,245 |
| Treasury General Account (WTREGEN) | 902,038 | 962,700 | +60,662 |

- Reserves fell $58.2 billion while the TGA rose $60.7 billion.
- Ratio: 58,245 / 60,662 = 0.96. In this week, close to 96 cents of each TGA dollar came out of reserves.
- The offset is not exact, because other Fed liabilities also moved during the week.
- Context: Fed total assets (WALCL, Wednesday level) rose only $5.7 billion that week, from 6,732,044 to 6,737,773. Overnight reverse repo (ON RRP) take-up was about $0.94 billion on Dec 3, 2026, so RRP was no longer a large buffer that could absorb TGA swings.

## Range check

The lowest weekly reserve reading in the file is 2,848,021 ($2.848 trillion) for the week ended Oct 29, 2025. The Dec 2, 2026 reading of 2,905,422 is low, but ten weeks since January 2025 were lower.

## Caveats

- One week is not a trend. The TGA rises around tax dates and coupon settlements as a matter of course.
- Weekly averages smooth daily swings.
- Historical data only. Nothing here is a forecast or investment advice.

## Sources

- FRED WRESBAL: https://fred.stlouisfed.org/series/WRESBAL
- FRED WTREGEN: https://fred.stlouisfed.org/series/WTREGEN
- FRED WALCL: https://fred.stlouisfed.org/series/WALCL
- Federal Reserve H.4.1, Dec 3, 2026: https://www.federalreserve.gov/releases/h41/20261203/
- NY Fed reverse repo operations: https://www.newyorkfed.org/markets/desk-operations/reverse-repo
