# Explainer 3: 5-year breakeven inflation rate

**Data:** [`data/five_year_breakeven_inflation_daily_2025-01-02_2026-12-15.csv`](../data/five_year_breakeven_inflation_daily_2025-01-02_2026-12-15.csv) (488 business days)
**Chart:** [`charts/3_five_year_breakeven_inflation_2026-12-16.png`](../charts/3_five_year_breakeven_inflation_2026-12-16.png)
**Pulled:** Dec 16, 2026, about 8:35 AM CT

![5-year breakeven inflation](../charts/3_five_year_breakeven_inflation_2026-12-16.png)

## What the series is

The **5-Year Breakeven Inflation Rate (T5YIE)** is the 5-year Treasury yield minus the 5-year Treasury Inflation-Protected Securities (TIPS) yield. It is the average inflation rate over the next five years at which an investor would earn the same return from a nominal Treasury and a TIPS. Percent, daily. Source: Federal Reserve Bank of St. Louis, FRED: https://fred.stlouisfed.org/series/T5YIE

Breakevens also reflect inflation risk premia and liquidity differences between nominal Treasuries and TIPS, so they are a market-implied gauge, not a pure inflation forecast.

## Worked examples

- **Latest:** 2.03% on Dec 15, 2026. This is the lowest value in the file, which starts Jan 2, 2025.
- **Lowest since Sept 2024:** scanning the full FRED history back from December 2026, the last time T5YIE was at or below 2.03% was Sep 27, 2024 (2.03%).
- **Change since the day before the Dec 9 hike:** 2.13% on Dec 8, 2026 to 2.03% on Dec 15, 2026 = -0.10 percentage points = -10 bp.
- **Change since the 2026 peak:** 2.72% on May 4, 2026 to 2.03% = -0.69 percentage points = -69 bp.
- **Cross-check:** on Dec 14, 2026, DGS5 4.70% minus DFII5 2.63% = 2.07%, equal to T5YIE on Dec 14.

## Caveats

- Breakevens move with risk premia and TIPS liquidity, not only expected inflation.
- Historical data only. Nothing here is a forecast or investment advice.

## Sources

- FRED T5YIE: https://fred.stlouisfed.org/series/T5YIE
- FRED DGS5: https://fred.stlouisfed.org/series/DGS5
- FRED DFII5: https://fred.stlouisfed.org/series/DFII5
- FOMC statement, Dec 9, 2026: https://www.federalreserve.gov/newsevents/pressreleases/monetary20261209a.htm
