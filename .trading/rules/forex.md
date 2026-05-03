---
scope: forex
paths:
  - ".trading/skills/**/forex/**"
  - ".trading/state/**/fx.*"
activates_when:
  - "instrument.class == 'fx'"
  - "symbol matches ^[A-Z]{6}$"
---

# Forex-only rules

These rules load **only** for FX workflows. Everything in `RISK.md` still
applies; these are additional constraints on top.

## Sessions

- Trade only during the London session (07:00–11:00 UTC) and the
  London/NY overlap (12:00–16:00 UTC).
- No entries inside the Tokyo-only window unless the pair is a JPY cross
  and has clear participation (volume / range > 20d median).

## Pairs

- Approved majors: EURUSD, GBPUSD, USDJPY, USDCHF, AUDUSD, USDCAD, NZDUSD.
- Approved crosses: EURGBP, EURJPY, GBPJPY, AUDJPY.
- Exotic pairs are not approved. Period.

## Sizing

- R is defined in account currency, not pip count. Always price the stop
  through the pair's pip value before sizing.
- Max leverage per open FX position: **10x notional**. Platform max is
  ignored; this is the house rule.

## Stops

- Min stop distance: **1.2 × ATR(14) on the 15m chart**, no tighter.
- No stops inside the last 15 minutes of round-number (.00 / .50) zones
  where stop-runs cluster.

## News

- No entries 15 min before or 30 min after the pair's native central-bank
  release or scheduled speakers.
- USD-leg pairs: also respect US CPI, NFP, FOMC, and PCE.

## Correlation

- Do not open two positions in the same direction on pairs with a rolling
  30d correlation above 0.75 (e.g. long EURUSD + long GBPUSD).
