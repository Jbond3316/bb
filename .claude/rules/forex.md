# Forex-Specific Rules

Load these rules only for FX workflows.

## Session filters

- Identify active session: Asia, London, New York, or overlap.
- Avoid initiating new positions immediately before major central-bank decisions,
  CPI, NFP, GDP, or unexpected intervention risk.
- Treat rollover spreads and thin-liquidity windows as execution blockers.

## Pair constraints

- Size positions from pip risk and account currency conversion.
- Account for correlated USD, EUR, JPY, GBP, commodity, and risk-on/risk-off
  exposure before approving another pair.
- If stop distance is inside normal spread expansion, produce "NO TRADE".

## Required FX output

- Pair.
- Session.
- Direction.
- Entry trigger.
- Stop in price and pips.
- Target(s) in price and pips.
- Risk per pip and total account risk.
- Event calendar check.
