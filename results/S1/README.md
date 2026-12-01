# Selection block S1: 16 Oct 2013 - 31 Dec 2014 (1 December 2026)

Native full-grid optimisation of EA v1.03 (commit `bae6e6d`) on the 1,320-point grid of docs/spec.md §7, plus buy
and hold on the same block. Deposit 10,000 USD, leverage 1:30, real ticks, 0 ms delay, M1 chart on `XAUUSD_2` with
`USA_500_Index_2`, financing at the S1 block rates (gold −1.00 / index −2.69 %/yr long, docs/costs.md). Criterion =
`OnTester`: net profit / maximum equity drawdown in money (−100 = stop-out, −10 = no basket).

Every run was checked by the research-b checker against its order (`orders/glfx-s1.json`, `orders/glfx-s1b.json`):
**ZGODNE** (consistent with the order, SHA-256 evidence intact). The map's top row was re-run as a single backtest
(S1-run1) and matched the map to the cent, which also confirms real ticks and the loading of the second symbol.

## Map (1,320 parameter sets)

| Measure | Value |
|---|---|
| Stop-outs (`OnTester` = −100) | **5 of 1,320 (0.4%)** |
| Runs without a basket | 0 |
| Net profit > 0 (sets without stop-out) | 1,302 of 1,315 |
| Net profit, median / max | 558 / 17,878 USD |
| Max equity drawdown, median / 90th pct / max | 4.6% / 12.4% / 60.5% |
| Trades, median (min-max) | 160 (28-1,184) |
| Ratio above buy and hold (0.53) | 1,192 of 1,320 (90%) |

Buy and hold S1 (S1-BH): +180.47 USD spread only, +117.88 with historical financing, max equity DD 2.18%, ratio 0.53.
Gold fell over the block while the S&P 500 rose, so the 50/50 basket gained little against its drawdown and buy and
hold is a weak bar here; beating it in S1 alone says little.

All five stop-outs have the smallest addition trigger (0.5%), no divergence cut and a multiplier of 1.75-2.0. They
end with an equity drawdown of 57-60% (the broker closes positions at the stop-out margin level, so the account is
not at zero, but most of the deposit is gone).

## Where the grid is strong

- **Multiplier** helps: the median ratio rises from 0.90 (×1.0) to 1.27 (×1.75-2.0), and the best sets sit at ×2.0,
  the upper edge of the grid.
- **Addition trigger** 0.75% has the best median (1.76); 0.5% has the most profit and every stop-out.
- **Take profit** and **trigger mode** matter little on their own (medians 1.03-1.14).
- **Divergence cut** off (0) has the best median but every stop-out; 3% is the safer side.

Top of the ranking: pass 119 (×2.0, price-drop trigger 0.5%, TP 0.5%, no cut) earns 17,878 USD at 15.8% drawdown
(ratio 4.32), but its neighbour with TP 0.75% is a stop-out, so it is **not** a plateau centre under the family rule.
Pass 679 (×2.0, price-drop 0.75%, TP 0.75%, cut 1.5%) has ratio 4.02 at 2.5% drawdown, and all its neighbours
qualify in S1. Families are chosen only after S2 and S3 (spec §7); the S1-only picture is not a selection.

S1-run1 (pass 119 re-run), USD: spread only 18,613.68; + commission 18,531.18; + tester financing 17,795.60;
+ historical daily financing 17,796.03; 506 deals; max equity DD 4,134.42 (15.77%).

## Files

- `S1-map.csv`: all 1,320 passes (inputs, `OnTester`, net profit, equity DD %, trades), from the MT5 XML.
- `glfx-s1b.summary.md` / `.json`: checker output for the map and S1-run1 (Polish, as written by the checker).
- `glfx-s1.summary.md` / `.json`: checker output for buy and hold.
