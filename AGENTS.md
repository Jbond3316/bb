# AGENTS

## Cursor Cloud specific instructions

### Repository overview

This repository (`bb`) is an AI agent-assisted trading workflow scaffold. The `main` branch currently contains only `README.md`. Unmerged scaffold branches (`cursor/scaffold-trading-system-b035`, `cursor/setup-claude-trading-system-37ee`) contain:

- Shell hooks (`.trading/hooks/`): `PreMarket.sh`, `PostTrade.sh`, `EndOfDay.sh`
- Agent definitions, skills, risk rules, broker config (all markdown/JSON — no application source code)

### No build system or dependencies

There is no `package.json`, `requirements.txt`, `Makefile`, `Dockerfile`, or any dependency manifest. No build step or dependency installation is needed.

### Running the hooks

The shell hooks are the only executable code. They require `bash`, `jq`, and `date` (all pre-installed). To run them from a scaffold branch checkout:

```bash
bash .trading/hooks/PreMarket.sh
TRADE_ID=X SYMBOL=AAPL SIDE=buy QTY=100 PRICE=185 bash .trading/hooks/PostTrade.sh
bash .trading/hooks/EndOfDay.sh
```

Hooks write state to `.trading/state/`, logs to `.trading/logs/`, and journal entries to `.trading/journal/` (all gitignored).

### Lint / test / build

No linter, test framework, or build system is configured. When application code is added, update this section accordingly.

### Environment variables (scaffold branches only)

Broker integration references these env vars (not needed until application code exists):
- `PAPER_API_KEY`, `PAPER_API_SECRET`, `PAPER_ACCOUNT_ID` — paper trading
- `LIVE_API_KEY`, `LIVE_API_SECRET`, `LIVE_ACCOUNT_ID` — live trading
