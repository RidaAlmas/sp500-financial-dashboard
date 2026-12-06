# S&P 500 Financial Performance Dashboard

An executive financial scorecard covering 496 S&P 500 companies — revenue, net income, margins, and quarterly growth — built with a SQL-first workflow.

**Live dashboard:** https://ridaalmas.github.io/sp500-financial-dashboard/dashboard/dashboard.html

## Project overview

Source data ships with several financial metrics stored as formatted text (e.g. `41.05B`, `24.6%`). The project parses these into clean numeric fields in SQLite, runs a set of analytical queries, and surfaces the results in a single self-contained interactive HTML dashboard — no server, no external dependencies beyond Google Fonts.

## Pipeline

1. **Load** — `snp500_companies_description.csv` (496 rows, 68 columns) loaded into a local SQLite database (`financial.db`), table `companies`.
2. **Clean** — Added five derived numeric columns by parsing suffix/percent text:
   - `revenue_num`, `income_num`, `market_cap_num` — parsed from `B`/`M`/`K` suffix strings into raw dollar values
   - `margin_num` — Net Profit Margin (ttm), stripped of `%`
   - `growth_num` — Quarterly Revenue Growth (YoY), stripped of `%`
3. **Analyze** — Six SQL queries (see `queries.sql`), exported to `results/*.csv`:
   - Summary KPIs (combined revenue/income, average margin/growth) across 487 companies with complete data
   - Top 10 by revenue, market capitalization, net margin, and quarterly revenue growth
   - Company count bucketed into five net margin tiers
4. **Visualize** — `dashboard.html` renders the full 487-company dataset client-side with:
   - Two live filters (net margin tier, revenue tier) that recompute every KPI, leaderboard, and the margin distribution
   - Four ranked leaderboards styled as numbered rows with inline proportional bars, not bar charts, for an executive-scorecard feel
   - Hover tooltips on each leaderboard row surfacing the company's full metric set

## Key findings (unfiltered)

| KPI | Value |
|---|---|
| Combined revenue | $15.1T |
| Combined net income | $1.56T |
| Average net margin | 13.9% |
| Average revenue growth (YoY) | 13.2% |

- **Largest by revenue:** Walmart ($611B), Amazon ($514B), Exxon Mobil ($399B)
- **Largest by market cap:** Apple ($2.34T), Microsoft ($1.86T), Alphabet (combined ~$2.4T across share classes)
- **Strongest net margins:** Public Storage (99.0%), Roper Technologies (84.6%), State Street (65.1%) — note: extreme margins here often reflect REIT/financial accounting structure rather than typical operating profitability
- **Fastest quarterly revenue growth:** Bank of New York Mellon (+338.5%), Vornado Realty (+327.5%), Warner Bros. Discovery (+245.4%) — largely driven by prior-year comparison base effects (e.g. WBD's post-merger comps)
- **Net margin distribution:** most companies cluster in the 0–20% range (327 of 487); 36 companies posted negative net margins

## Repo structure

- `data/` — `financial.db` (SQLite), `companies_full.csv`, and the six query-result CSVs
- `sql/queries.sql` — the six analytical queries
- `dashboard/dashboard.html` — self-contained interactive dashboard (open in any browser)
- `tableau/` — starter Tableau workbook (`sp500_scorecard.twb`) and its data file; keep both in the same folder (untested starter, may need small fixes)

## Tools used

SQLite, SQL, Python (pandas, for cleaning), HTML/CSS/vanilla JS (no framework or build step).
