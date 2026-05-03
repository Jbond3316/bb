# Terse Trading Output

Use this output style when the user wants only actionable trade ideas.

## Format

For each idea, output:

```text
TICKER / MARKET
Setup: breakout | pullback | no trade
Direction:
Trigger:
Invalidation:
Targets:
Risk:
Catalysts:
Gate: PASS | FAIL
```

Do not include motivational language, unsupported conviction, or extra commentary.
If a risk rule fails, output `NO TRADE` first.
