# RISK — Core Risk Rules

These rules are authoritative. Every agent, skill, hook, and plugin MUST load
and respect them before any trade decision is made. If a rule here conflicts
with a setup, the rule wins and the trade is skipped.

## Account sizing

- Account risk unit (R): **1.00% of account equity** per trade.
- Daily loss limit: **-3R** realized. Stop trading for the session when hit.
- Weekly loss limit: **-6R** realized. Flat the book and review the journal.
- Max concurrent open risk: **3R** across all positions.
- Max concurrent positions: **5**.

## Per-trade rules

- Max position size: **the smaller of**
  - 25% of account equity notional, OR
  - position sized so stop distance = 1R.
- Max single-name exposure: **15% of account equity** notional.
- Max sector exposure: **30% of account equity** notional.
- Hard stop-loss is **required** on entry. No "mental stops".
- Stop-loss logic:
  - Long: stop below the invalidation level (swing low, structure break, or
    2x ATR(14), whichever is closer without being inside noise).
  - Short: mirror of the above above the invalidation level.
- Minimum reward:risk to take the trade: **2.0 : 1**.
- Partial profit: scale 1/3 at +1R, move stop to breakeven.
- Final target: trail behind structure or close at +3R, whichever comes first.

## Drawdown behavior

- Intraday drawdown of -2R: size down to 0.5R per trade for the rest of session.
- Rolling 5-day drawdown of -8R: trading paused until `journal-analyzer` agent
  signs off on a written review stored in `.trading/journal/`.

## Instrument eligibility

- Equities: min avg daily volume 1M shares, min price $5.
- Options: min open interest 500, max bid/ask spread 10% of mid.
- FX: majors and liquid crosses only. See `.trading/rules/forex.md` for the
  extra forex-only constraints.
- Crypto: top-20 by spot volume on the configured broker only.

## Do-not-trade

- No trading 2 minutes before or after scheduled high-impact macro prints
  (FOMC, CPI, NFP, ECB, BoE, BoJ). The `PreMarket.sh` hook loads the calendar.
- No averaging down. Ever.
- No new entries in the final 10 minutes of the regular session unless
  explicitly allowed by an active plugin (e.g. `plugins/alerts`).

## Overrides

Personal overrides live in `RISK.local.md` (gitignored). Overrides may only
make rules **stricter**, never looser. Any loosening is ignored.
