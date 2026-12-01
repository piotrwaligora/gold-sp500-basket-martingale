# Cost model: spread, commission, financing

Analysis by Claude, 1 December 2026; rates and start date approved by Piotr the same day. Applies to every MT5 run of this study.

## 1. What the first diagnostic run showed

The tester charged financing ("swap") as a fixed amount per lot per day, copied from the broker's symbols in
October 2026: gold −54.73 USD per lot per day, US500 −1.40 USD per lot per day. A fixed amount per lot is a
percentage of today's price. Applied to older, lower prices it overstates the cost several times:

| Block | Gold price (approx.) | Gold, % per year charged by the tester | US500 (approx.) | US500, % per year charged by the tester |
|---|---|---|---|---|
| 2012-2014 | 1,450 | 13.6 | 1,650 | 30.5 |
| 2016-2018 | 1,250 | 15.8 | 2,400 | 21.0 |
| 2020-2022 | 1,750 | 11.3 | 3,700 | 13.6 |
| 2023-2025 | 2,400 | 8.2 | 5,200 | 9.7 |

Prices are rough block levels, for scale only. In the diagnostic run (Q1 2018) the measured charge was about 15% a
year on gold and 19% on US500.

## 2. Financing model (approved by Piotr: GO, 1 Dec 2026)

A broker charges a long CFD roughly **notional × (USD benchmark rate + markup) / 360 per day**, three times on the
rollover day. We rebuild that:

- **Benchmark rate:** effective federal funds rate, daily (FRED series `DFF`, downloaded 1 Dec 2026, last value
  2026-11-27, SHA-256 `65bffaea…7d837f`).
- **Markup:** implied by the broker's own October 2026 swap: annual rate = swap per lot per day × 360 / notional per
  lot, minus the federal funds rate on 15 Oct 2026 (3.88%).

| Symbol | Swap per lot per day | Price 15 Oct 2026 | Implied rate | Markup |
|---|---|---|---|---|
| Gold (XAUUSD) | −54.73 USD (100 oz) | 4,111.6 | 4.79% | **0.91%** |
| US500 | −1.40 USD (1 × index) | 7,774 | 6.48% | **2.60%** |

The gold markup is lower because gold financing is the USD rate minus the gold lease rate, plus the broker's markup.

**In MT5** both symbols are switched to swap mode *interest on the current price* (`SYMBOL_SWAP_MODE_INTEREST_CURRENT`,
annual rate over a 360-day year), so the charge follows the price as it does at a broker, and it stays inside the
tester's equity, drawdown and stop-out. Each run uses the average benchmark rate of its block plus the markup:

| Block | Period | Fed funds average | Gold long, % per year | US500 long, % per year |
|---|---|---|---|---|
| Diagnostic D1 | 2018-01-15..2018-03-31 | 1.45 | 2.37 | 4.06 |
| S1 | 2013-10-16..2014-12-31 | 0.09 | 1.00 | 2.69 |
| C1 | 2015 | 0.13 | 1.05 | 2.74 |
| S2 | 2016-2018 | 1.08 | 1.99 | 3.68 |
| C2 | 2019 | 2.16 | 3.07 | 4.76 |
| S3 | 2020-2022 | 0.71 | 1.63 | 3.32 |
| C3 | 2023-2025 | 4.79 | 5.71 | 7.40 |
| C4 | 2026-01-01..2026-10-09 | 3.65 | 4.57 | 6.26 |
| Full history | 2013-10-16..2026-10-09 | 1.92 | 2.83 | 4.52 |

The full-history run (H1) needs one rate; it gets the 2012-2026 average. **The report adds a variant with the exact
daily rate**, computed from the deal list (lots × notional × (federal funds rate of that day + markup) / 360), so the
cost conclusions do not depend on block averages.

Before every series the symbol settings are read back and recorded with the order; the settings that were replaced
are saved, so the change can be undone.

## 3. Commission

Tickmill Raw: 3 USD per lot per side on gold, 0 on indices. The tester does not charge commission on these custom
symbols. The EA includes it in every decision (`InpCommission*PerLotSide`), and the report subtracts it from the deal
list ("spread + commission").

## 4. Spread

The spread is the bid/ask of the Dukascopy ticks, tick by tick. Sample: the 15th of every month, 10:00-22:00 server
time, median of all ticks:

| Year | Gold (USD) | US500 (index points) |
|---|---|---|
| 2012 | 0.36 | **0.00** |
| 2013 | 0.32 | 0.43 |
| 2014 | 0.28 | 0.44 |
| 2015 | 0.30 | 0.56 |
| 2016 | 0.28 | 0.51 |
| 2017 | 0.23 | 0.50 |
| 2018 | 0.23 | 0.46 |
| 2019 | 0.29 | 0.46 |
| 2020 | 0.41 | 0.50 |
| 2021 | 0.34 | 0.51 |
| 2022 | 0.35 | 0.51 |
| 2023 | 0.33 | 0.51 |
| 2024 | 0.38 | 0.51 |
| 2025 | 0.58 | 0.51 |
| 2026 | 0.61 | 0.52 |

**Data defect: US500 has a zero spread (bid = ask) from February 2012 to February 2013**, with very few ticks a day
(about 3-4 thousand against 40 thousand later). Trading the index there is free, which would flatter every strategy.
Fix (approved by Piotr, 1 Dec 2026): the study starts after this period. AI Factory also refuses any period with an
unexplained gap of 24 hours or more in the source ticks; the last US500 gaps are 2013-03-25 (41 h), 2013-08-26 (25 h)
and 2013-10-11..15 (76 h, until 03:00 UTC on the 15th). The study therefore starts on **2013-10-16** (S1 = 2013-10-16..2014-12-31, full history
from 2013-10-16); there is no gap after that date in either symbol.

These are Dukascopy spreads, not Tickmill's; the live Tickmill spread can be compared in the MT5 symbol window.

## 5. Data range

The tick data ends on **2026-10-15 (gold) and 2026-10-09 (US500)**, so the last checking block C4 ends on 2026-10-09.
