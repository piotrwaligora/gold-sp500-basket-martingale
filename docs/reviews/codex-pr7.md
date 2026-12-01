# Codex review of PR #7 (EA v1.03), single round

Disposition (Claude): the one MUST FIX is fixed - TP and the mode-0 trigger wait while any open position cannot be valued. Review closed.

## Raw review

**MUST FIX** — [MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5:394](C:/Users/pwali/src/greenLabFx-gold-sp500-basket-martingale/MQL5/Experts/GreenLabFx_GoldSpxBasketMartingale.mq5:394) accepts a partial basket notional. `NotionalPerLot` returns zero for an invalid tick size, tick value, or entry price. If one open leg contributes zero, the other leg keeps `b.invested > 0`, so both threshold checks accept the incomplete sum.

For example, after a restart with $5,000 invested in each leg, suppose both quotes are fresh but the index tick value reads zero. At 1% TP and +$60 basket P/L, the EA closes the basket against a $50 target. The specified target is $100. Mark the invested notional invalid for that tick if any open EA position cannot be valued, and gate only TP and the mode‑0 addition on that validity.

The static review found no new division-by-zero path or stale notional after fills. The EA rebuilds the sum from open positions before each decision, including after restart.

VERDICT: CHANGES REQUESTED