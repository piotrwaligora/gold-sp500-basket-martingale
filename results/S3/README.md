# Selection block S3: 1 Jan 2020 - 31 Dec 2022 (2 December 2026)

Same grid, EA (v1.03, commit `c00570f`) and settings as S1 and S2, financing at the S3 block rates (gold −1.63 /
index −3.32 %/yr long, docs/costs.md). Orders: `orders/glfx-s3.json`. The block holds the COVID crash (2020) and the
2022 bear market.

## Evidence status (limitation, as in S2)

All 1,320 parameter sets were computed (MT5: "total passes 1333 (successful 1320 passes)"). Twelve passes failed at
the start with "history processing error (02 USA_500_Index_2)" and one later with "no disk space in ticks generating
function"; MT5 re-ran each successfully. Factory's pass-budget rule therefore marked the job INTERRUPTED and kept no
results file in its evidence, so the checker reports the map NIEZGODNE and the re-run NIEPOTWIERDZONE. MT5 XML
SHA-256 `6739b523715ab7aa5626c7f17657c664b0f20f73c478de34495de2fb7c230486`, 1,320 unique sets. The top row re-run
S3-run1 matches its pass by hand to the cent: MT5 net 12,382.73 USD (12,339.11 + 43.62 profile commission),
920 deals, equity DD 14.34%. Buy and hold (S3-BH) is ZGODNE.

## Map (1,320 parameter sets)

| Measure | S3 | S2 | S1 |
|---|---|---|---|
| Stop-outs | **358 (27.1%)** | 14 (1.1%) | 5 (0.4%) |
| Net profit > 0 (no stop-out) | 962 of 962 | 1,306 of 1,306 | 1,302 of 1,315 |
| Max equity DD, median / 90th pct / max | 37.4% / 76.6% / 109.5% | 7.6% / 22.0% / 75.8% | 4.6% / 12.4% / 60.5% |
| Max equity DD without stop-out, median | 28.4% | 7.5% | 4.6% |
| Trades, median (min-max) | 808 (20-7,698) | 382 (86-2,824) | 160 (28-1,184) |
| Ratio above buy and hold | 953 (72%; B&H 0.36) | 1,273 (96%; B&H 0.56) | 1,192 (90%; B&H 0.53) |

Buy and hold S3: +589.83 USD spread only, +319.81 with historical financing, max equity DD 8.14%.

Stop-outs by input (of 120 / 264 / 440 sets per value):

- **Addition trigger:** 0.5% 103 (86%), 0.75% 68, 1.0% 49, 1.25% 31, 1.5-2.0% 23-25, 2.25% **4**, 2.5% 15, 2.75% 10,
  3.0% **5**.
- **Divergence cut:** off 235 (53%), 1.5% 61 (14%), 3% 62 (14%).
- **Multiplier:** ×1.0 9 (3%), ×1.25 60, ×1.5 86, ×1.75 95, ×2.0 108 (41%).
- Take profit and trigger mode: no clear effect (79-95 and 178-180).

339 of the 358 S3 stop-outs are sets that survived both S1 and S2 (every S1 or S2 stop-out also stops out in S3):
S3 is the block that separates robust settings from fragile ones. (A partial export after 369 passes showed 40%
stop-outs; the full map has 27%, because stop-outs finish sooner and were over-represented early.)

Top row: pass 184 (×2.0, basket-loss trigger 2.25%, TP 0.5%, no cut), ratio 4.15, 12,383 USD at 14.3% DD.

## Files

- `S3-map.csv`: all 1,320 passes from the MT5 XML.
- `glfx-s3.summary.md` / `.json`: checker output (Polish), with the statuses above.
