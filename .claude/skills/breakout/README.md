# Breakout Setup Detection

Use this skill to evaluate continuation or reversal breakouts.

## Required inputs

- Instrument and timeframe.
- Prior range high/low.
- Volume or participation context.
- Catalyst or market regime.
- Planned invalidation level.

## Valid setup

A breakout candidate is valid only when:

1. Price closes outside a well-defined range or structure level.
2. Volume, volatility expansion, or market context confirms participation.
3. Retest behavior does not immediately reclaim the broken level against the trade.
4. The stop can be placed beyond the failed-breakout level with acceptable risk.
5. Target distance offers at least 2R before major opposing structure.

## Failure conditions

Return `NO TRADE` if:

- The range is not clearly defined.
- The breakout occurs into nearby major resistance/support.
- Liquidity is thin or spread is large relative to the stop.
- News or scheduled events dominate the setup.
- Position size would violate `RISK.md`.

## Output checklist

- Breakout level.
- Confirmation signal.
- Entry trigger.
- Stop / invalidation.
- First target and management rule.
- Maximum risk in account percentage.
