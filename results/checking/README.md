# Checking blocks C1-C4 (H2): 3 December 2026

The three families frozen in `results/families/DECISION.md` before any of these runs, and buy and hold, one backtest
each per block, financing at each block's rates (docs/costs.md), deposit 10,000 USD, 1:30, real ticks, EA commit
`6a19083`. No optimisation. All 16 runs checked by the research-b checker: **ZGODNE**. Orders: `orders/glfx-c1.json` ..
`glfx-c4.json`.

Families: **A** ×1.5 / basket-loss trigger 2.25% / TP 1.25% / cut 3%; **B** ×1.75 / 2.5% / 0.75% / 6%;
**C** ×1.5 / 3.5% / 0.5% / 3%.

## Results (net after commission and historical financing, USD; max equity DD; ratio = net / max DD in money)

| Block | Buy and hold | Family A | Family B | Family C |
|---|---|---|---|---|
| C1 2015 | −174.78, DD 3.2%, ratio −0.55 | −4.77, DD 9.8%, −0.00 | −98.27, DD 10.3%, −0.09 | +57.14, DD 3.4%, 0.16 |
| C2 2019 | +488.13, DD 1.1%, 4.54 | +595.87, DD 1.0%, 5.92 | +652.51, DD 1.5%, 4.23 | +522.54, DD 1.0%, 5.01 |
| C3 2023-25 | +2,883.96, DD 5.4%, 4.62 | +5,494.94, DD 22.3%, 1.93 | +5,513.40, DD 20.7%, 2.06 | +4,516.18, DD 13.4%, 2.67 |
| C4 2026 (to 9 Oct) | +56.69, DD 16.8%, 0.03 | **−6,916.04, DD 75.7%**, −0.72 | +4,321.99, **DD 77.0%**, 0.45 | +4,105.08, **DD 51.5%**, 0.65 |
| Sum of the four | +3,254.00 | −830.00 | +10,389.63 | +9,200.94 |

From the EA's summary line: no run hit a stop-out. In C4 the families reached 9-10× the balance in exposure
(A 9.72×, B 9.05×, C 9.63×) and the lowest margin level fell to 48.3% (A), 53.2% (B) and 99.6% (C); A and B also had
an addition refused for lack of margin. In C1-C3 the largest exposure was 6.25× (A, C3) with a margin level of 250%
or more.

## Verdict under the frozen criterion

| Family | Verdict | Reason |
|---|---|---|
| A | **FAIL** | C4: drawdown 75.7% (> 35%) and a loss of 69% of the deposit (> 10%); sum of the four blocks negative |
| B | **FAIL** | C4: drawdown 77.0% (> 35%) |
| C | **FAIL** | C4: drawdown 51.5% (> 35%) |

**H2: no family passes.** Up to 2025 the families were profitable in every block but one small loss each (A and B in
2015) and stayed within a 22% drawdown; the 2026 gold run-up and sell-off drove all three far past the criterion's
35% limit, and Family A, the first choice of all three analyses, lost 69% of the deposit in nine months. Against
buy and hold the ratio is better in C1 and mostly in C2, worse in C3 (a strong bull market in which buy and hold
had a small drawdown) and mixed in C4.

## What this means for the roadmap

- Without a stop loss or a cap on additions, a parameter set that survives three selection blocks and three checking
  years can still lose most of the account in one bad year: the tail decides, as the selection maps already hinted
  (all stop-outs in S3).
- Study #2 (docs/backlog.md) adds exactly the two missing protections: a cap on additions (`InpMaxLevels`; the families
  reached level 3-4 in C4) and an account stop at x% of the account.
- The full-history map (step 4, H1) remains in the plan; it is long (spec §8) and is ordered only with Piotr's go-ahead.
