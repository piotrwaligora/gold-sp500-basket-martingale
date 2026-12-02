# Selection block S2: 1 Jan 2016 - 31 Dec 2018 (2 December 2026)

Same grid, EA (v1.03) and settings as S1 (results/S1/README.md), financing at the S2 block rates (gold −1.99 /
index −3.68 %/yr long, docs/costs.md). Orders: `orders/glfx-s2.json`.

## Evidence status (limitation)

The map ran all 1,320 parameter sets (MT5: "total passes 1321 (successful 1320 passes)"). Pass 805 failed once
with the tester error "no disk space in ticks generating function" (22:44, 1 Dec) and MT5 re-ran it successfully.
Factory's pass-budget rule counts every pass MT5 reports, so it marked the job INTERRUPTED and did not record the
results file in its evidence; the research-b checker therefore reports the map NIEZGODNE and the winner re-run
NIEPOTWIERDZONE (nothing to compare with). A re-collection from the MT5 cache failed (runner error) and a full
re-run was cancelled: on 2 Dec Piotr decided to use these data.

What still holds: the MT5 XML (SHA-256 `8e920f2cb8296ce37b4a56078341e98bba0f10037dc8879c7a965deac905eb35`) has 1,320
unique parameter sets covering the grid, and the winner re-run S2-run1 (job checked ZGODNE by Factory) matches its
pass by hand to the cent: MT5 net 2,792.33 USD (2,727.89 + 64.44 profile commission added by the checker),
1,232 deals, equity DD 4.95%. Buy and hold (S2-BH) is ZGODNE.

## Map (1,320 parameter sets)

| Measure | S2 | S1 |
|---|---|---|
| Stop-outs | **14 (1.1%)** | 5 (0.4%) |
| Net profit > 0 (no stop-out) | 1,306 of 1,306 | 1,302 of 1,315 |
| Net profit, median / max (USD) | 1,252 / 45,374 | 558 / 17,878 |
| Max equity DD, median / 90th pct / max | 7.6% / 22.0% / 75.8% | 4.6% / 12.4% / 60.5% |
| Trades, median (min-max) | 382 (86-2,824) | 160 (28-1,184) |
| Ratio above buy and hold | 1,273 (96%; B&H 0.56) | 1,192 (90%; B&H 0.53) |

Buy and hold S2: +467.80 USD spread only, +248.42 with historical financing, max equity DD 4.22%.

12 of the 14 stop-outs have the smallest addition trigger (0.5%), 13 have no divergence cut, 11 have multiplier 2.0.
The median ratio is flat across the multiplier (1.49-1.69) and best for triggers 1.5-1.75% (1.79-1.85).

Top row: pass 773 (×1.75, basket-loss trigger 0.5%, TP 1%, cut 1.5%), ratio 5.21, 2,792 USD at 4.95% DD,
1,232 trades. As in S1, the top rows sit at the 0.5% trigger, the edge of the grid where the stop-outs are.

## Files

- `S2-map.csv`: all 1,320 passes from the MT5 XML.
- `glfx-s2.summary.md` / `.json`: checker output (Polish), with the statuses above.
