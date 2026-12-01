# Backlog

Ideas that are **not** part of study #1 (docs/spec.md v1.0). They change the hypothesis, so they wait for its
answer and get their own spec, selection blocks and checking blocks.

## Version 2: only if a family shows an edge in the checking blocks (H2 = yes)

Decided by Piotr (1 Dec 2026): if the edge is confirmed, add these two exits to the EA.

1. **Trailing take profit** ("let profits run"): once the basket reaches +X% of the invested notional it is not closed
   at once; the exit trails the basket's best P/L at a distance of Y%. New inputs: activation X, distance Y.
2. **Both-legs profit exit**: close the basket when each leg is up at least Y% since its average entry, as an
   alternative to (or together with) the basket take profit. New input: Y (0 = off).

Considered and not chosen for version 2 (may come back): a basket stop loss as % of equity, and a cap on the number of
additions (`InpMaxLevels`, already in the EA, 0 = no cap in study #1).

Also noted: splitting `InpDivergencePct` into a separate divergence cut and breakeven switch was discussed on
1 Dec 2026 and rejected; param1 stays as specified.
