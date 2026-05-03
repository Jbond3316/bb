# /scan

Scan the active watchlist for approved trading setups.

## Required inputs

- Watchlist path or instrument list.
- Timeframe(s).
- Account equity for risk calculations.
- Market session and intended holding period.

## Procedure

1. Read `RISK.md` and any local overrides that are visible to the user.
2. Load the applicable strategy skill from `.claude/skills/`.
3. Inspect each instrument for:
   - Trend and market regime.
   - Setup trigger quality.
   - Stop distance and liquidity.
   - Scheduled catalysts or news risk.
   - Correlation with existing ideas.
4. Rank candidates by:
   - Clean invalidation.
   - Reward/risk.
   - Liquidity relative to stop size.
   - Event risk.
5. Return only candidates that pass the execution gate.

## Output

For each candidate, provide:

- Symbol.
- Strategy.
- Direction.
- Trigger.
- Stop/invalidation.
- Target or exit logic.
- Risk amount and position size formula.
- Failed conditions that would cancel the setup.

If no candidate passes, return `NO TRADE`.
