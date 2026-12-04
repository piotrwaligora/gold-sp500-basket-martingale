# Full history and task 1c: 3-4 December 2026

Operator's tasks after the checking blocks (results/checking): **1a** buy and hold over the whole history, **1b** the
frozen families A, B, C as one continuous run to the end of 2025 and to 9 October 2026, **1c** (exploratory) a 2026
optimisation, new families chosen on four blocks, an independent pick by Codex, and the chosen families over the whole
history; finally one table of every variant. Deposit 10,000 USD, 1:30, real ticks, EA commit `ab8fc09` (EA v1.03,
unchanged since `bae6e6d`). Net = after spread, commission and historical financing (docs/costs.md). Runs to 2025
use the rates of 2013-10-16..2025-12-31 (average Fed funds 1.8142%: gold -2.72/+0.90, index -4.41/-0.79 %/yr);
runs to 2026 the rates of 2013-10-16..2026-10-09 (gold -2.83/+1.01, index -4.52/-0.68). All 16 backtests checked by
the research-b checker: **ZGODNE** (`glfx-*.summary.md`).

## 1c: optimisation and family choice

- **2026 grid** (C4-map, original 1,320 points, C4 rates): 689 stop-outs (52%), median equity DD 69%, lowest 20.3%.
  With the 675-point extension 1 (C4-ext, run on 3 Dec): 111 stop-outs; its 75 shared points match C4-map exactly.
- **Four-block rule** (S1, S2, S3, C4; amendment of the three-block rule for this exploratory task): no stop-out in
  any block, ratio above buy and hold in at least 3 of 4, plateau centre. On the original grid + extension 1 every
  robust centre had multiplier 1.0 and trigger 3.25-4.0, the upper edge of the grid.
- **Extension 2**, pre-registered in the orders `glfx-x1..x4` before submission: mode 0, multiplier 1.0-1.25,
  trigger 4.0-6.0, TP 0.75-2.0, cut 6-9/1.5 = 324 points per block. **No stop-out in any block.** The 8 points shared
  with extension 1 match exactly in every block. The best region now lies inside the grid (trigger 4.0-4.75,
  TP 0.75-1.0), so no further extension.
- Union of the three grids: 2,236 points; 828 with a stop-out in some block; 1,403 qualify; 926 plateau centres
  (`maps/plateau-centres-4-blocks.csv`). Robustness filters (worst-block DD ≤ 30%, neighbours' DD ≤ 35%, at least 2
  steps from any stop-out): 251.
- **Chosen families** (multiplier / mode / trigger % / TP % / cut %): **D** 1.0/0/4.0/1.0/7.5 (best balance),
  **E** 1.25/0/4.5/0.75/7.5 (most profit, worst DD 29.4%), **F** 1.0/0/5.0/1.5/6.0 (lowest DD).
- **Codex** (gpt-6.2-astra, effort high, one run, given the maps and the rule but not Claude's choice;
  `codex-pick-*.md`, in Polish) found the same counts (1,403 / 926), would trade **no** point (the best centre earns
  about 220 USD in its weakest block), and named one family for further testing: **G** 1.0/0/4.5/0.75/7.5.

| Family | S1 2013-14 | S2 2016-18 | S3 2020-22 | C4 2026 |
|---|---|---|---|---|
| D | 0.92, 2.8%, +265, 34 | 1.91, 3.0%, +603, 78 | 1.34, 18.3%, +2,506, 246 | 0.84, 26.5%, +2,623, 104 |
| E | 0.78, 2.7%, +219, 32 | 2.16, 2.9%, +640, 96 | 1.03, 24.3%, +2,554, 262 | 0.79, 29.4%, +2,781, 130 |
| F | 0.62, 2.7%, +172, 16 | 1.02, 3.7%, +400, 62 | 0.76, 21.2%, +1,645, 114 | 0.60, 22.4%, +1,562, 52 |
| G | 0.78, 2.7%, +219, 32 | 2.16, 2.9%, +640, 96 | 0.61, 19.5%, +1,450, 230 | 0.73, 25.3%, +2,202, 110 |

(ratio, max equity DD, net USD, trades per block, from the maps.)

## One table of every variant (start 16 Oct 2013, 10,000 USD)

| Variant | 10,000 → | CAGR | Max DD | Net/DD | Worst full year | Longest without a new high | Min margin level | Stop-outs |
|---|---|---|---|---|---|---|---|---|
| Buy and hold, 26% of capital (to 2026) | 15,117 | 3.23% | 12.0% | 2.62 | 2022: −861 (−7.6%)* | 1,413 days* | 7,562% | 0 |
| Buy and hold, whole 10k (to 2026) | 30,545 | 8.98% | 31.5% | 2.63 | 2022: −3,466 (−22.4%)* | 1,413 days* | 1,694% | 0 |
| A to 2025 | 22,544 | 6.89% | 15.9% | 3.94 | 2016: +17 (+0.2%) | 481 days | 423% | 0 |
| A to 2026 | 27,037 | 7.96% | 42.4% | 1.59 | 2016: −353 (−3.3%) | 847 days | 153% | 0 |
| B to 2025 | 23,294 | 7.17% | 13.3% | 5.05 | 2015: +355 (+3.3%) | 113 days | 414% | 0 |
| B to 2026 | 27,562 | 8.12% | 50.9% | 1.33 | 2017: +320 (+2.8%) | 118 days | 136% | 0 |
| C to 2025 | 19,597 | 5.67% | 13.8% | 5.28 | 2016: −154 (−1.5%) | 1,409 days | 856% | 0 |
| C to 2026 | 23,541 | 6.82% | 28.1% | 2.19 | 2016: −161 (−1.6%) | 1,469 days | 271% | 0 |
| D to 2025 | 17,564 | 4.72% | 21.2% | 2.71 | 2015: +76 (+0.7%) | 415 days | 948% | 0 |
| D to 2026 | 20,588 | 5.72% | 16.7% | 3.44 | 2015: +80 (+0.8%) | 438 days | 895% | 0 |
| E to 2025 | 18,335 | 5.09% | 21.5% | 3.35 | 2014: +147 (+1.5%) | 313 days | 723% | 0 |
| E to 2026 | 20,812 | 5.81% | 21.6% | 3.03 | 2015: +146 (+1.4%) | 313 days | 623% | 0 |
| F to 2025 | 16,421 | 4.15% | 19.8% | 2.80 | 2018: +46 (+0.4%) | 417 days | 1,124% | 0 |
| F to 2026 | 18,099 | 4.68% | 19.6% | 2.64 | 2022: +55 (+0.4%) | 316 days | 1,033% | 0 |
| G (Codex) to 2025 | 17,699 | 4.79% | 19.4% | 3.01 | 2015: +83 (+0.8%) | 406 days | 979% | 0 |
| G (Codex) to 2026 | 19,609 | 5.32% | 18.9% | 3.29 | 2022: +122 (+0.9%) | 313 days | 894% | 0 |

- **Max DD** = MT5 "Equity Drawdown Relative" (the largest DD in %). Earlier summaries of 1b quoted the "Maximal" row
  (largest DD in money, with its % at that moment): B to 2025 is 13.3%, not 12.7%; C to 2025 13.8%, not 10.4%.
- **Net/DD** = net / maximal equity DD in money (the OnTester ratio).
- **Worst full year** for the martingale runs counts closed trades only; a loss held in an open basket does not show
  there (it shows in Max DD). **Longest without a new high** = longest gap between two balance highs; a basket held
  in a loss closes nothing, so this includes time under water.
- \* Buy and hold holds one position to the end, so these two columns come from a daily valuation of the basket from
  the Dukascopy tick files (financing spread linearly), an approximation; its daily max DD is 10.8% / 33.9%
  (MT5: 12.0% / 31.5%).
- D to 2025 has a larger DD than D to 2026 on the same prices: the 0.1-point difference in swap rates shifts basket
  closes and the two paths part from 2020. The result of the strategy is sensitive to small cost changes.
- Helpers: research-b `tools/scratch/common_table.py`, `bh_curve.py`, `families4.py`.

## Conclusions

- All 16 runs survive 2013-2026 without a stop-out.
- The 1c families carry less risk than A, B, C in 2026 (DD 17-22% instead of 28-51%, margin level never below about
  620%) but return only 4.2-5.8% a year. With multiplier 1.0 they are plain fixed-size buying on dips, not a martingale.
- **No martingale variant beats buy and hold of the whole deposit** (8.98% a year, DD 31.5%). Over the full history to
  2026 the best variant within a 30% DD is C (6.82%, DD 28.1%), 2.2 points a year behind buy and hold.
- The operator's hurdle (beat monthly S&P 500 DCA by at least 4 points a year with max DD ≤ 30%) is out of reach for
  this strategy on this data: it is about 6 points a year short if DCA earns roughly what buy and hold does (to be
  measured in study #3).

## Limitations

- 1c is exploratory: 2026 took part in choosing D-G and is no longer a checking period; choosing the best of 2,236
  points inflates the result. 1c does not feed the family choice of study #2.
- C4-map, S2-ext2 and S3-ext2 carry the Factory PASS_BUDGET flag (MT5 re-ran failed passes; the job is marked
  INTERRUPTED), as S2 and S3 did; each XML has every grid point once and the shared points match the other grids to
  the cent. The completed maps (C4-ext, S1-ext2, C4-ext2) are NIEPOTWIERDZONE only because the order has no run of
  the same pass to show the second symbol was loaded.
- The first C4-map attempt (`508bc4aa`) died with a Factory runner error (WinError 1450); `aebf7c18` is the re-run.
