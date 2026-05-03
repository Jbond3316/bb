---
name: pullback
description: Use when a trending symbol pulls back to a well-tested moving average or prior breakout level and shows a reversal signal in the direction of the trend. Covers 20EMA/50SMA pullbacks, VWAP reclaims on the intraday timeframe, and continuation retests of a prior breakout. Not for mean-reversion in a range — this is trend continuation only.
---

# Pullback / trend-continuation logic

## When this fires

- Higher-timeframe trend is clearly up: price > rising 50 SMA, 20 EMA > 50 SMA.
- Price has pulled back **3–10 bars** into dynamic support:
  - 20 EMA (preferred on daily), or
  - 50 SMA (deeper pullback), or
  - the breakout level of the prior leg (retest).
- Pullback is **orderly**: max retrace ≤ 50% of the prior impulse leg.
- Volume on the pullback is declining vs. the impulse leg.
- A reversal candle prints at support: hammer, bullish engulfing, or an
  inside-bar break in trend direction.

## Trigger

- Entry on a break of the reversal candle's high (long) or low (short).

## Invalidation / stop

- Below the reversal candle's low (long),
- or 1.25 × ATR(14) below entry,

  whichever is **closer** without being inside the candle body.

## Targets

- T1 = prior swing high → scale 1/3, move stop to breakeven.
- T2 = prior swing high + measured move of the impulse leg.
- Trail remainder behind the 10 EMA, exit on close below 20 EMA.

## Disqualifiers

- Pullback has already made a lower low on the working timeframe.
- 20 EMA is flat or rolling over.
- Pullback bar closes below the moving average by > 0.5 × ATR(14).
- Broader index (SPY/QQQ) is in a clear downtrend that day.

## Score (0–100)

- +25 strong prior impulse (≥ 3R in one leg)
- +20 reversal candle at the moving average (not above/below)
- +20 declining volume into the pullback
- +15 index tailwind (SPY/QQQ green, trending)
- +10 R:R ≥ 2.5
- +10 sector leadership

## Output contract

Same JSON shape as the `breakout` skill, with `"setup": "pullback"`.
