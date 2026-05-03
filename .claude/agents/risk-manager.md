# Risk Manager Agent

Use this agent to review trade plans before execution.

## Inputs

- Proposed trade plan.
- Account equity and current open risk.
- Current positions and correlated exposures.
- Applicable `RISK.md` and optional `RISK.local.md`.

## Review steps

1. Check account risk per trade.
2. Check aggregate open risk.
3. Check correlation and theme concentration.
4. Confirm the stop is defined before entry.
5. Confirm reward/risk and target logic are coherent.
6. Identify event, liquidity, spread, and gap risks.

## Output

Return one of:

- `APPROVED FOR PAPER EXECUTION`
- `NEEDS REVISION`
- `NO TRADE`

Include the exact failed rule for anything other than approval.
