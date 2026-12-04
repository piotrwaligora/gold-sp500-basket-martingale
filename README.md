# greenLabFx: Gold + S&P 500 Basket Martingale

A **greenLabFx** research project by greenLab: forex and CFD strategy research, done in the open.

**Can diversification save a martingale?** This is an open, reproducible study of a buy-only martingale on a
50/50 basket of gold (XAUUSD) and the S&P 500 index (US500). We backtest it in the MetaTrader 5 strategy tester on
real tick data with realistic retail costs.

> Status (4 Dec 2026): selection blocks, checking blocks and full history done. No variant beats buy and hold of the whole deposit (8.98% a year); see `results/full-period/README.md`.
> Not investment advice. Martingale position sizing can lose the whole account. This repository is research.

## The thesis

Two observations motivate the study:

1. **Both assets have risen over the long run.** Someone who bought gold and the S&P 500 thirty years ago and held
   them, with or without monthly top-ups, would be well ahead today.
2. **They often move independently.** In a stock-market panic investors frequently sell equities and buy gold, so
   one leg of the basket cushions the other. Sometimes both fall together.

A martingale ("double down after a loss") always wins in theory, unless you run out of money to double with. Then
the account is wiped out. The question is whether two rising, weakly correlated assets reduce that risk enough to
matter.

We test two hypotheses, in this order:

| | Hypothesis | Answered by |
|---|---|---|
| **H1** | A buy-only 50/50 gold + S&P 500 basket martingale **does not wipe out the account** from October 2013 to October 2026, under realistic costs. | Share of tested parameter sets that hit a stop-out, worst drawdown, lowest margin level |
| **H2** | If it survives, it **beats buy-and-hold** of the same 50/50 basket on return and on return per unit of risk. | Net profit, CAGR, return / max drawdown against the buy-and-hold benchmarks |

If H1 fails, the study ends with a clear answer: diversification does not save this martingale. If H1 holds and H2
fails, the martingale adds risk without adding value over simply holding both assets. Only if both hold do we
develop the strategy further (trailing exits, filters).

## What the literature says (and does not say)

- Gold acts as a **safe haven for stocks in extreme market conditions, but only briefly**: about 15 trading days
  after a shock ([Baur & Lucey, 2010](https://econpapers.repec.org/RePEc:bla:finrev:v:45:y:2010:i:2:p:217-229);
  [working paper](https://www.tcd.ie/triss/assets/PDFs/iiis/iiisdp198.pdf)).
- Later work covering 1990-2021 finds **no reliable negative gold-stock correlation** during the 2007-09 crisis or
  COVID-19 ([PMC9013628](https://pmc.ncbi.nlm.nih.gov/articles/PMC9013628)). Press coverage of a newer study
  reports a **rising positive correlation** with the S&P 500 since 2006
  ([ii.co.uk](https://www.ii.co.uk/analysis-commentary/should-investors-rethink-golds-safe-haven-status-ii537008)).
- A rebalanced **50/50 S&P 500 + gold portfolio** returned roughly 10.5% a year over 1971-2020 with lower volatility
  than either asset alone
  ([Perth Mint](https://www.perthmint.com/news/investor/investor-knowledge/diversify-or-let-your-winners-run-how-to-encourage-your-portfolio-to-bloom/)).
- We found **no peer-reviewed study of a martingale on a multi-asset basket**. Practitioner backtests on single
  instruments report that averaging down leaves the average trade unchanged and makes the worst trade worse
  ([MQL5 blog](https://www.mql5.com/en/blogs/post/779359)).

This gap is the reason for the study.

## The strategy in one paragraph

Open a buy on both legs with equal notional value (50% gold, 50% S&P 500). Close the whole basket when its combined
profit, net of commission and swap, reaches a target. If one leg is up and the other down by a set amount, cut the
basket (switchable). If the basket loses a set amount, add to both legs with the volume multiplied by a set factor.
Repeat until the basket target is hit, or until the broker's stop-out ends the account. There is no stop loss in the
base version: that is exactly what H1 tests. Full rules and parameters: [docs/spec.md](docs/spec.md).

## Test setup

| Item | Value |
|---|---|
| Platform | MetaTrader 5 strategy tester, **every tick based on real ticks**, 0 ms execution delay (delay tested separately) |
| Data | Dukascopy tick history imported as MT5 custom symbols `XAUUSD_2` and `USA_500_Index_2` (server clock GMT+2 with EU DST). The data is licensed and **not included** in this repository |
| Period | 2013-10-16 to 2026-10-09: the index data before has no spread (2012-13) or day-long gaps (last one 11-15 Oct 2013) |
| Account | 10,000 USD for the main runs, one 1,000 USD control run, leverage 1:30 |
| Costs | Spread from the tick data; commission as on a Tickmill Raw account (3 USD per lot per side on gold, 0 on indices); financing = historical federal funds rate + the broker's markup ([docs/costs.md](docs/costs.md)) |
| Position size | Fixed: 0.01 lot of gold plus the equal-value index leg, multiplied on each addition. No money management in this study, so the martingale itself is what is measured |
| Benchmark | Buy-and-hold of the same 50/50 basket, bought once with the same base volume |

Every result is reported in three cost variants built from the deal list: spread only, spread + commission, and
spread + commission + financing, plus a variant with the exact daily financing rate. **A configuration that is
profitable only on spread is rejected.** The broker's current swap applied to past prices would overstate financing
3-10 times, so the tester's swap is rebuilt from historical rates ([docs/costs.md](docs/costs.md)).

## Method

1. **Diagnostics.** Short runs on known drawdown windows (early 2018, late 2018, February-April 2020) with settings
   that force additions. We check on the deal list that additions, volumes and basket exits behave exactly as
   specified.
2. **Selection maps on interleaved blocks:** October 2013-2014, 2016-2018 and 2020-2022. One native MT5 optimisation over a
   1,320-point full grid per block; each top row is re-run as a single backtest and must match to the cent.
3. **Parameter families by a rule written before any map is seen** ([docs/spec.md](docs/spec.md) §7): no stop-out
   in any block, better return / drawdown than buy-and-hold in at least two of three blocks, and a stable
   neighbourhood (a plateau, not a single peak). The families are committed before any checking run is ordered.
4. **Checking blocks for H2:** 2015, 2019, 2023-2025 and 2026 to 9 October. No year is dropped after the
   fact: 2026, with a gold bubble and its burst, is part of the test.
5. **Full continuous history for H1:** the same 1,320-point map from October 2013 to October 2026. A martingale's risk
   depends on the order of events, so survival is judged on one uninterrupted run, not on cut blocks.
6. **Buy-and-hold benchmark** on every block and on the full history, under the same costs.

Outcome labels: **EDGE** (confirmed on data not used for selection, robust to realistic costs), **NO EDGE**
(correctly tested variants show no advantage), **INCONCLUSIVE** (insufficient or incomplete evidence),
**TECHNICAL FAILURE** (an EA, data or infrastructure defect prevents a verdict). An unfinished study is never
labelled NO EDGE.

## How this project is built: one human, two AI models

| Role | Who | Responsibility |
|---|---|---|
| Research lead | **Piotr** | The thesis, every research decision, the choice of candidates, any demo or live decision |
| Architect and developer | **Claude** (Anthropic, Claude Opus 5.5, via Claude Code) | Research design, the EA in MQL5, test orders, result checks and write-ups |
| Independent reviewer | **Codex** (OpenAI, `gpt-6.2-astra`, high reasoning) | Independent review of every EA and tool change; the author never approves its own code |
| Test execution | Local MT5 execution harness (private) | Compiles the EA, runs the tester and the native optimiser, stores reports with SHA-256 evidence |

Work happens in small iterations: one branch and one pull request per step, reviewed before merge. Commits and files
written by Claude carry a Claude co-author line or marker.

## Repository layout (planned)

```
docs/spec.md                 strategy rules, parameters, experiment protocol
MQL5/Experts/                the EA (single .mq5 file)
orders/                      one JSON order per test series: the single source of truth for every run
results/                     summaries, deal-list cost variants, charts, SHA-256 of the MT5 evidence
experiment-ledger.csv        every MT5 run: order, task id, status, verdict
```

## Roadmap

- [ ] Research design and EA specification (this PR)
- [ ] EA implementation + independent Codex review
- [ ] Diagnostic runs (additions and basket exits verified on the deal list)
- [ ] Selection maps October 2013-2014, 2016-2018, 2020-2022 (3 × 1,320 passes), re-runs, benchmark
- [ ] Parameter families chosen by the pre-registered rule and committed
- [ ] Checking blocks 2015, 2019, 2023-2025, 2026 (H2)
- [ ] Full-history map October 2013 to October 2026 (H1)
- [ ] Final report: H1 and H2 verdicts

## Licence

Copyright (c) 2026 greenLab (Piotr). All rights reserved. The source is public for review and portfolio purposes; no licence to
use, copy or sell the EA is granted.

---
Research design and code co-written with [Claude Code](https://claude.com/claude-code); reviewed by Codex.
