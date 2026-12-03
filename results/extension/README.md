# Grid extension (spec amendment 1): S1-S3, 2-3 December 2026

One native full-grid map per selection block on the extension grid: mode 0 (basket loss), multiplier 1.0-2.0,
addition trigger 2.0-4.0%, take profit 0.5-1.5%, divergence cut 3 / 4.5 / 6% (675 points each). Same EA source and
settings as the original maps, financing at each block's rates. Orders: `orders/glfx-e1.json`, `glfx-e2.json`,
`glfx-e3.json`.

## Determinism check

The 75 points shared with the original grid (mode 0, trigger 2.0-3.0, TP 0.5-1.0, cut 3%) match the original maps
exactly in all three blocks (net profit, equity DD and trades): 225 of 225 identical.

## Evidence status

- **S1-ext** (task 54718c5b) and **S2-ext** (task d901653f): Factory jobs COMPLETED / PASSED, 675 passes each. A first
  S1-ext attempt (b20e0e4e) failed with a Factory runner error (WinError 1450, system resources) and was re-run.
- **S3-ext** (task 84c40106): all 675 sets computed (MT5: 676 total, 675 successful); Factory marked the job
  INTERRUPTED by its pass-budget rule, as for the S2 and S3 maps; the data are used on Piotr's decision. The Factory
  process itself stopped after this map and was restarted; it then recorded the result.

## Results

| Measure | S1-ext | S2-ext | S3-ext |
|---|---|---|---|
| Stop-outs | 0 | 0 | 4 (0.6%) |
| Max equity DD, median / max | 3.2% / 8.0% | 4.5% / 11.3% | 25.3% / 98.9% |
| Net profit > 0 | 674 of 675 | 675 of 675 | 671 of 671 (no stop-out) |
| Ratio above buy and hold | 616 (91%) | 668 (99%) | 671 (99%) |

Median ratio by addition trigger (S1 / S2 / S3): 2.0% 1.17 / 1.61 / 1.85; 2.25% 1.33 / 1.85 / 1.96; 2.5% 1.24 /
1.76 / 1.44; 3.0% 1.29 / 2.04 / 0.93; 3.5% 0.87 / 1.84 / 1.08; 4.0% 0.63 / 1.22 / 0.98. In the hardest block (S3)
the ratio peaks at 2.0-2.25% and falls beyond 2.5%: the robust trigger region is inside the extended grid, not at
its edge. The divergence cut beyond 3% helps in S1 and S2 but not in S3 (medians 1.21 / 1.12 / 1.02 for 3 / 4.5 /
6%). The take profit up to 1.5% changes little (S3 medians 1.06-1.13).

The four S3 stop-outs are all at multiplier 2.0, trigger 2.25%, with a wide cut (4.5% or 6%).

Files: `S1-ext.csv`, `S2-ext.csv`, `S3-ext.csv` (all passes from the MT5 XML; `InpAddTriggerMode` fixed at 0).
