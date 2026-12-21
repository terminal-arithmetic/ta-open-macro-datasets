# Terminal Arithmetic Open Macro Datasets

Primary-source U.S. macro data behind three published Terminal Arithmetic charts, packaged for citation and reuse. Every series comes from FRED (Federal Reserve Bank of St. Louis) and is traced to its original publisher: the Federal Reserve Board (H.4.1, IORB), the Federal Reserve Bank of New York (SOFR), and the St. Louis Fed (T5YIE).

More from Terminal Arithmetic: [terminal-arithmetic.pages.dev](https://terminal-arithmetic.pages.dev/) · [Everything Model of Bitcoin](https://terminal-arithmetic-btc.pages.dev/) · [X @TerminalArith](https://x.com/TerminalArith)

## Contents

| # | Dataset | Rows | Coverage | Primary sources | Explainer |
|---|---|---|---|---|---|
| 1 | [`data/fed_reserves_vs_tga_weekly_2025-01-01_2026-12-02.csv`](data/fed_reserves_vs_tga_weekly_2025-01-01_2026-12-02.csv) | 101 | Jan 1, 2025 - Dec 2, 2026 (weekly) | FRED WRESBAL, WTREGEN | [Explainer 1](explainers/1_fed_reserves_vs_tga.md) |
| 2 | [`data/sofr_minus_iorb_daily_2026-01-02_2026-12-11.csv`](data/sofr_minus_iorb_daily_2026-01-02_2026-12-11.csv) | 235 | Jan 2 - Dec 11, 2026 (daily) | FRED SOFR, IORB | [Explainer 2](explainers/2_sofr_minus_iorb.md) |
| 3 | [`data/five_year_breakeven_inflation_daily_2025-01-02_2026-12-15.csv`](data/five_year_breakeven_inflation_daily_2025-01-02_2026-12-15.csv) | 488 | Jan 2, 2025 - Dec 15, 2026 (daily) | FRED T5YIE | [Explainer 3](explainers/3_five_year_breakeven_inflation.md) |

- [`data/datapackage.json`](data/datapackage.json): Frictionless Tabular Data Package descriptor with field types, units, source series, temporal coverage and suggested citations.
- [`charts/`](charts/): the published Terminal Arithmetic chart for each dataset (16:9 PNG).
- [`scripts/leak_check.sh`](scripts/leak_check.sh): privacy scan; exit 0 means zero hits.
- [`LEAK_CHECK_REPORT.md`](LEAK_CHECK_REPORT.md): saved scan output.

## What is deliberately not included

Only observed primary-source data and simple derived spreads. No model outputs, projections, forecasts, or internal research records.

Series left out on licensing grounds: FRED CBBTCUSD (Coinbase: "Reproduction of Coinbase data in any form is prohibited except with the prior written permission of Coinbase") and FRED BAMLH0A0HYM2 high-yield spreads (ICE Data Indices, same restriction).

## How to cite

> Terminal Arithmetic, "Terminal Arithmetic Open Macro Datasets," dataset [1], [2] or [3], 2026. Underlying data: [FRED series citation from `data/datapackage.json`].

Please also cite the original FRED series, for example:

> Board of Governors of the Federal Reserve System (US), Reserve Balances with Federal Reserve Banks: Week Average [WRESBAL], retrieved from FRED, Federal Reserve Bank of St. Louis.

## License

Terminal Arithmetic's compilation, derived column, explainers and charts: [CC BY 4.0](LICENSE). The underlying observations are U.S. Federal Reserve data as distributed by FRED; please follow FRED's citation guidance.

## Disclaimer

Historical data and arithmetic only. Nothing in this repository is a forecast or investment advice.
