# /scan — watchlist scan command

Trading shortcut. Scans the active watchlist, ranks setups, and flags the
opportunities worth a second look. Still useful as a one-shot even though
most of the work lives in skills now.

## Contract

- Input: optional symbol list. If omitted, use
  `.trading/state/<today>.watchlist.json` produced by `PreMarket.sh`.
- Output: a ranked table with one row per candidate.

## Ranking columns

1. **Symbol**
2. **Setup** — which skill matched (e.g. `breakout`, `pullback`)
3. **Score** — 0–100, higher is better
4. **Entry** — trigger price
5. **Stop** — invalidation price
6. **Target** — first scale-out
7. **R:R** — reward-to-risk at first target
8. **Size** — shares/contracts per `RISK.md`
9. **Notes** — 1 short line

## Behavior

1. Load risk rules from `RISK.md` (and `RISK.local.md` if present).
2. For each symbol, evaluate every skill under `.trading/skills/` and keep
   the best-matching setup per symbol.
3. Drop anything that cannot satisfy:
   - min R:R 2.0
   - sizing constraints
   - instrument eligibility
   - do-not-trade windows
4. Sort by Score desc, then R:R desc.
5. Print the top 10. Anything below score 60 goes under a `— marginal —` fold.

## Example

```
SYMBOL  SETUP     SCORE  ENTRY    STOP     TARGET   R:R   SIZE   NOTES
NVDA    breakout     84  118.40   115.90   124.00   2.24  120    vol 1.8x avg
META    pullback     78  502.10   496.00   515.00   2.11   40    held 20EMA
...
— marginal —
AMD     breakout     58  ...
```

## Notes

- This command does **not** place orders. It only proposes. Execution goes
  through the skills + plugins path with explicit confirmation.
