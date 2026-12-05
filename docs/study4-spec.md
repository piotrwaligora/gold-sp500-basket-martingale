# Study #4: gold + S&P 500, daily-reset funds 1×/2×/3×, 1971-2026, costs and Polish taxes

Version 1.0, 5 December 2026. Written by Claude from Piotr's request of 5 Dec 2026 (22:48, "mega interested in 2× on
the two assets"). Pure Python on daily data, no MT5, no Factory. **Fixed before any number of this study was
computed.** Not investment or tax advice: a historical simulation with simplified rules.

## 1. Questions

1. Study #3 found gold + S&P 500 half/half in a 2× daily-reset fund at 21.8-22.5% a year (monthly purchases,
   2013-2026, DD 41-42%). That is one regime: both assets rising, mostly low rates. How do 1×, 2× and 3× behave in
   the regimes 2013-2026 never saw: the 1970s (stagflation, gold ×20), 1981-2000 (gold falling for 20 years, T-bills
   8-14% = expensive leverage), 2001-2010 (lost decade of the S&P 500, 2008)?
2. Does 2× beat 1× after costs in every decade and in what share of 10-year windows? How deep and how long are the
   drawdowns?
3. Half/half versus S&P 500 alone versus gold alone; the effect of rebalancing.
4. Polish taxes (simplified): ETF + ETF with 19% tax on every sale, ETF + ETF in an IKE account (no tax), physical
   gold 1× (no VAT, no PIT after 6 months, dealer spread, storage) + S&P 500 ETF 1× or 2×.
5. Piotr's criterion (docs/backlog.md): +4 points a year over monthly purchases of an S&P 500 fund with dividends, at
   a maximum drawdown of at most 30%.

## 2. Data (downloaded 5 Dec 2026 23:01-23:04 local time; raw files, checksums and sources in research-b
`data/study4/`, not published here)

| Series | Source | Used for |
|---|---|---|
| S&P 500 daily close (price index) | `SP500.csv` of github.com/fja05680/dow-sp500-100-years (Yahoo-based, 1927-12-30 .. 2019-12-23) | segment A |
| Gold, London PM fixing, USD/oz, daily | Bank of England database, series XUDLGPD (1979-01-02 .. 2017-05-26) | segment A from 1979 |
| Gold, Frankfurt fixing, DEM/kg, daily | Deutsche Bundesbank BBEX3.D.XAU.DEM.EA.AC.C01 (1968-06-18 .. 1998-12-30) | segment A before 1979 |
| USD/DEM, Frankfurt, daily | Deutsche Bundesbank BBEX3.D.USD.DEM.AA.AC.000 | converts the Frankfurt gold price to USD/oz (÷ 32.1507466 oz/kg) |
| 3-month T-bill, daily (%) | FRED DTB3 (1954 ..) | financing of the leverage |
| Fed funds, daily | FRED DFF (research-b `data/fred/DFF.csv`, as study #3) | validation run only (§7) |
| S&P 500 dividends, monthly (annual rate, index points) | Shiller data via github.com/datasets/s-and-p-500 (`data.csv`, to 2026-09) | dividend yield |
| Gold and S&P 500 daily closes 2013-10-16 .. 2026-10-09 | Dukascopy tick files in D:\fx (XAUUSD, USA_500_Index), exactly study #3's closes (research-b `out/st3-letf/closes.csv`) | segment B |

The LBMA's own files, Stooq and FRED's former LBMA series could not be used (blocked or withdrawn); the Bank of
England and Bundesbank series are the London and Frankfurt fixings themselves.

**Closed data (binding): 2011-09-19 .. 2013-10-15 and everything after 2026-10-09.** The scripts drop these dates
on loading and assert that no window, statistic or chart touches them. Hence two segments:

- **Segment A: 1971-08-23 .. 2011-09-16.** Calendar = the S&P 500 trading days. Gold: Frankfurt fixing in USD/oz up
  to 1978-12-29, London PM fixing from 1979-01-02 (the series is chained by daily returns; only returns matter). A
  gold quote missing on an S&P trading day (holiday in London or Frankfurt) is carried forward (zero return that day,
  the move is caught on the next quote). **Start 1971-08-23**: gold left the 35 USD peg on 15 Aug 1971, and Frankfurt
  gold and currency trading were closed until 23 Aug 1971, the first day with fresh quotes of all series. (US citizens
  could own gold only from 31 Dec 1974, and gold ETFs exist only since 2004: the funds before then are hypothetical,
  as all daily-reset leveraged funds before 2006.)
- **Segment B: 2013-10-16 .. 2026-10-09.** Study #3's weekday calendar and closes, unchanged.

T-bill: the last DTB3 value on or before the previous day (missing values carried forward). Dividends: the Shiller
monthly dividend D of the day's month (the last available month, 2026-09, carried forward to 2026-10-09); daily yield
`y_t = D / P_{t-1} × d/365`.

**Data check (descriptive, before the results):** on the overlaps, daily returns of the downloaded series against
D:\fx (gold London vs XAUUSD 2013-10-16 .. 2017-05-26; S&P fja vs USA_500_Index 2013-10-16 .. 2019-12-23) and
Frankfurt-in-USD vs London gold (1979-01-02 .. 1998-12-30): correlation of daily returns, mean absolute difference,
annualised return of each, largest single-day gap. A correlation below 0.95 stops the study until explained.

## 3. The fund

Daily-reset fund on one asset, leverage L = 1, 2, 3, NAV at each close:

`NAV_t = NAV_{t-1} × max(0, 1 + L × (r_t + k × y_t) − (L − 1) × (R_{t-1} + s) × d/360 − TER × d/365)`

- r_t = the asset's price return since the previous close, d = calendar days since it, R = T-bill (%/100).
- **s = financing spread 0.5 or 1.0 points** (both computed; L = 1 has no financing).
- TER as study #3: S&P 500 0.07 / 0.60 / 0.75%, gold 0.15 / 0.98 / 0.98% (1× / 2× / 3×).
- y_t = S&P 500 dividend yield (gold none); **k = 0.85** (an Irish-domiciled UCITS fund loses 15% US withholding tax
  on dividends; this is what a Polish investor's fund gets). One sensitivity table with k = 1.0 (gross).
- A fund cannot go below zero; a day with a fall of 1/L wipes it out (checked and reported).

## 4. Plans, assets, rebalancing

- **Uśrednianie** (monthly purchases): 2,000 USD on the first day, then 400 USD on the first trading day on or after
  the 15th of every later month (study #3). **Lump**: 10,000 USD on the first day, nothing added.
- Assets: gold alone, S&P 500 alone, **both** (every amount half/half), all three in L = 1, 2, 3 (both funds of a
  half/half portfolio have the same L, except variant c in §5).
- Purchases at the day's close, fractional units, no commission (ETF commissions are small at these amounts; stated).
- Rebalancing (half/half only): **none** (study #3); **yearly** on the first trading day of each calendar year after
  the start, back to 50/50; **threshold**: at any close where one half is outside 40-60% of the portfolio, back to
  50/50 at that close. Deposits are always split half/half (no "buy the underweight").

## 5. Polish tax variants (simplified general rules, computed in USD)

- **none** = no tax: USD baseline and equally an IKE account (no tax on gains if kept to the end). IKE did not exist
  before 2004 and has a yearly limit (2026: about 28 thousand PLN ≈ 7.7 thousand USD), which fits 2,000 + 400 a
  month but not a lump of 10,000 in one year: stated, not modelled.
- **a) PIT19** (ETF + ETF on an ordinary brokerage account): 19% of the net realised gain of each calendar year.
  FIFO lots per fund. Realised = every sale: rebalancing, the tax-payment sales and the final liquidation. Gains and
  losses of both funds are netted within the year; a net loss of a year is carried forward 5 years, at most 50% of
  that loss used in any one year. The tax of year Y is paid on the first trading day of Y+1 by selling both funds pro
  rata (that sale is a realised event of Y+1). On the last day everything is sold and the last year's tax is
  deducted from the final value. Accumulating funds: dividends are not taxed separately.
- **b) IKE** = "none" above.
- **c) Physical gold 1× + S&P 500 ETF** (L = 1 or 2; the S&P part under PIT19 or in IKE). There is no physical gold
  2×. Gold is bought at `P × (1 + g/2)` and valued and sold at `P × (1 − g/2)` (P = the fixing), **g = dealer spread
  2 / 4 / 6% round trip**; **storage 0 or 0.3% a year** (daily, taken from the ounces). Gold is exempt from PIT when
  sold after 6 months counted from the end of the month of purchase (FIFO); a sale of a younger lot pays 12% of its
  gain (lowest rate of the scale; not netted with the ETF). No VAT on investment gold. Rebalancing as §4 (each trade
  of physical gold pays the spread).

Simplifications (listed in the report): tax in USD, not PLN (currency gains and the PLN rate are ignored; USD/PLN is
reliable only from the 1990s); tax paid in January instead of by 30 April; no broker or FX fees; funds and accounts
assumed to exist in every year.

## 6. Windows

| Code | Dates | Note |
|---|---|---|
| D70 | 1971-08-23 .. 1980-12-31 | 9.4 years |
| D80 | 1981-01-01 .. 1990-12-31 | |
| D90 | 1991-01-01 .. 2000-12-31 | |
| D00 | 2001-01-01 .. 2010-12-31 | |
| P13a | 2013-10-16 .. 2023-10-15 | |
| P10 | 2016-10-09 .. 2026-10-09 | = study #3 P10 |
| P13 | 2013-10-16 .. 2026-10-09 | = study #3 P13 (validation, §7) |
| L40 | 1971-08-23 .. 2011-09-16 | the whole of segment A |
| Rolling | 10-year windows starting on the first trading day of every month (and the segment's first day), ending on the last trading day before start + 10 years; only windows lying wholly in segment A or wholly in segment B | about 360 + 37 |

Each window starts from zero (new money, new plan).

## 7. Validation gate (before any historical result is used)

1. **Reproduce study #3.** Segment B with study #3's settings (its closes, Fed funds instead of T-bill, s = 0,
   constant dividend yield 0 / 1.3 / 1.8% gross, no rebalancing, no tax) must reproduce research-b
   `out/st3-letf/letf-measures.csv` for gold, S&P and half/half, 1×/2×/3×, both plans, P13 and P10: IRR within 0.3
   points, maximum DD within 1.5 points. If not, the difference is explained first and no historical result goes into
   the conclusions.
2. **Bridge.** The same windows with this study's settings (T-bill + s, Shiller dividends × 0.85), to show how much
   the assumptions alone move study #3's numbers.
3. Hand checks in the review: a few days of NAV, one month of purchases, one rebalance, one tax year.

## 8. Measures (per window and variant)

IRR (money-weighted; = CAGR for lump; after tax for the tax variants), maximum drawdown of the unit value
(time-weighted, as study #3; tax payments lower it, deposits do not), longest time under a previous high (days, to
recovery or to the window's end), worst full calendar year of the unit value, return/DD = IRR / max DD, final value
and whether it is below the money paid in. Per rolling set: median, 10th percentile and worst window; share of
windows where 2× beats 1× (same asset, costs and tax); share meeting Piotr's criterion against S&P 500 1× uśrednianie
with dividends under the same tax treatment.

## 9. Variants computed

- **Core**: {gold, S&P, half/half} × L {1, 2, 3} × s {0.5, 1.0} × plan {uśrednianie, lump} × rebalancing {none,
  yearly, threshold} (half/half only) × tax {none, PIT19}: every window, including rolling.
- **Physical gold (c)**: g {2, 4, 6}% × storage {0, 0.3}% × S&P L {1, 2} × S&P tax {PIT19, IKE} × rebalancing
  {none, yearly, threshold} × plan × s: every fixed window; rolling windows at g = 4%, storage 0.3%, s = 0.5.
- **Sensitivity**: k = 1.0 (gross dividends), core half/half and S&P, tax none, fixed windows.

## 10. Implementation and outputs

Deterministic stdlib-only Python scripts in research-b `tools/scratch/study4_*.py` (implemented by Codex, reviewed
by Claude), unit tests with hand-computed cases. Outputs: research-b `out/study4/` (all measures as CSV, validation
note), this repository `results/study4/` (README + CSV tables), the conclusion in `docs/backlog.md`, and Piotr's
report in Polish.
