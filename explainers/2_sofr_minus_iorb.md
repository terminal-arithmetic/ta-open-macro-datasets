# Explainer 2: Repo rate (SOFR) vs interest on reserve balances (IORB)

**Data:** [`data/sofr_minus_iorb_daily_2026-01-02_2026-12-11.csv`](../data/sofr_minus_iorb_daily_2026-01-02_2026-12-11.csv) (235 business days)
**Chart:** [`charts/2_sofr_minus_iorb_2026-12-14.png`](../charts/2_sofr_minus_iorb_2026-12-14.png)
**Pulled:** Dec 14, 2026, about 8:35 AM CT

![SOFR minus IORB](../charts/2_sofr_minus_iorb_2026-12-14.png)

## What the series are

- **SOFR:** Secured Overnight Financing Rate, the cost of overnight borrowing secured by Treasury collateral. Percent. Source: Federal Reserve Bank of New York, via FRED: https://fred.stlouisfed.org/series/SOFR
- **IORB:** Interest Rate on Reserve Balances, what the Fed pays banks on reserves. Percent. Source: Federal Reserve Board, via FRED: https://fred.stlouisfed.org/series/IORB
- **spread_bp:** (SOFR - IORB) x 100, in basis points, rounded to the nearest basis point. This column is computed by Terminal Arithmetic from the two primary series.

When SOFR trades at or above IORB, cash lenders can earn as much or more in repo than banks earn on reserves. Market watchers often read persistent SOFR-above-IORB prints as a sign that reserves are less abundant, though month-end, settlement dates and bill issuance can also lift SOFR.

## Worked examples

1. **Peak in the recent window:** Nov 30, 2026, SOFR 4.03% vs IORB 3.90%. Spread = (4.03 - 3.90) x 100 = +13 bp.
2. **Recent window count:** from Oct 22 to Dec 11, 2026 there are 35 SOFR business days. On 31 of them the spread was 0 bp or higher. The four days below zero were Nov 6 (-1), Nov 9 (-2), Nov 10 (-1) and Dec 11 (-2).
3. **Earlier baseline:** from May 1 to Sep 30, 2026 (105 business days) the average spread was -2.84 bp, about 3 bp below IORB.
4. **After the Dec 9, 2026 Fed hike:** IORB rose from 3.90% to 4.15% effective Dec 10. SOFR was 4.15% on Dec 10 (spread 0) and 4.13% on Dec 11 (spread -2 bp).

## Caveats

- The spread is a market price, not a direct measure of reserve scarcity.
- The Fed's Standing Repo Facility is designed to cap repo spikes.
- Historical data only. Nothing here is a forecast or investment advice.

## Sources

- FRED SOFR: https://fred.stlouisfed.org/series/SOFR
- FRED IORB: https://fred.stlouisfed.org/series/IORB
- NY Fed SOFR: https://www.newyorkfed.org/markets/reference-rates/sofr
- FOMC statement, Dec 9, 2026: https://www.federalreserve.gov/newsevents/pressreleases/monetary20261209a.htm
