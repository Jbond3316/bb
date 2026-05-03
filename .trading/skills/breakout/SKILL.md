---
name: breakout
description: Use when a symbol is coiling into a well-defined horizontal or ascending resistance on increasing relative volume, and you need to decide whether to take the break, where to place the stop, and where to scale. Covers classic consolidation breakouts, opening range breakouts (ORB), and flag-on-flag continuations. Not for gap-and-go or news spikes — those live in a separate skill.
---

# Breakout setup detection

## When this fires

- Price has built **≥ 3 touches** of a horizontal or rising resistance line
  over the last 10–60 bars on the working timeframe.
- Range contraction: last 5 bars' ATR ≤ 0.7 × ATR(20).
- Relative volume on the breakout bar ≥ 1.5 × 20-bar average.
- Higher timeframe trend is up (or neutral-up) — don't fight the tape.
- No scheduled blackout window in the next 30 minutes.

## Trigger

- Entry on a **close** above resistance + 0.1 × ATR(14) buffer.
- Alternative: stop-limit through the level with limit offset ≤ 0.2 × ATR(14).

## Invalidation / stop

- Below the most recent higher low inside the consolidation, **or**
- 1.0 × ATR(14) below entry,

  whichever is **closer** without being inside the pattern's noise band.

## Targets

- T1 = entry + 1R → scale 1/3, move stop to breakeven.
- T2 = measured move of the consolidation height.
- Trail the remainder behind the 10 EMA on the working timeframe.

## Disqualifiers

- Breakout bar is a doji or has > 60% upper wick (rejection).
- Relative volume < 1.2× on the trigger bar.
- Price is within 1R of a higher-timeframe supply zone.
- Earnings inside the next 2 sessions.

## Score (0–100)

- +30 clean structure (3+ touches, tight range)
- +20 rel vol ≥ 2.0 on trigger bar
- +20 higher-timeframe trend aligned
- +15 sector in top quartile today
- +10 R:R ≥ 3.0
- +5 catalyst present (earnings beat, upgrade, etc.)

## Output contract

```json
{
  "symbol": "NVDA",
  "setup": "breakout",
  "score": 84,
  "entry": 118.40,
  "stop": 115.90,
  "targets": [120.90, 124.00],
  "rr": 2.24,
  "size": 120,
  "notes": "3rd touch, rel vol 1.8x, QQQ trending"
}
```
