# Claude Trading System Starter

This repository implements a Claude-style trading workflow like the structure in
the reference image. It is designed to help you scan, plan, risk-check, journal,
and review trades with deterministic files that Claude Code can read.

The default mode is paper trading. The included files do not place live broker
orders.

## File map

```text
.
├── RISK.md                         # Canonical risk policy
├── RISK.local.md.example           # Personal risk overrides template
├── broker.json.example             # Broker config template; copy locally only
├── .claude/
│   ├── commands/scan.md            # Watchlist scanning workflow
│   ├── skills/
│   │   ├── breakout/README.md      # Breakout setup rules
│   │   └── pullback/README.md      # Pullback setup rules
│   ├── agents/
│   │   ├── market-researcher.md    # Catalyst and market context role
│   │   ├── risk-manager.md         # Exposure and downside review role
│   │   └── journal-analyzer.md     # Post-trade mistake detection role
│   ├── output-styles/terse.md      # Compact trade idea format
│   ├── plugins/alerts/README.md    # Alert integration contract
│   ├── rules/forex.md              # Path-scoped FX workflow rules
│   ├── settings.json               # Shared Claude settings and permissions
│   └── settings.local.json.example # Local Claude settings template
└── .trading/
    ├── hooks/
    │   ├── PreMarket.sh            # Creates pre-market context snapshot
    │   ├── PostTrade.sh            # Appends journal entries
    │   └── EndOfDay.sh             # Saves daily state snapshot
    ├── journal/                    # Local trade journal output
    ├── state/                      # Local session state
    └── watchlists/default.txt      # Starting watchlist
```

## Setup

1. Copy local templates:

   ```sh
   cp RISK.local.md.example RISK.local.md
   cp broker.json.example broker.json
   cp .claude/settings.local.json.example .claude/settings.local.json
   ```

2. Edit the local files for your account, markets, and paper broker. These files
   are gitignored by default.

3. Update `.trading/watchlists/default.txt` with the symbols you want to scan.

4. Run the pre-market hook:

   ```sh
   ./.trading/hooks/PreMarket.sh
   ```

5. Ask Claude Code to use `.claude/commands/scan.md` against your watchlist.

6. For each candidate, route the result through:

   - `.claude/agents/market-researcher.md`
   - `.claude/agents/risk-manager.md`
   - one matching skill in `.claude/skills/`

7. Log any paper trade:

   ```sh
   SYMBOL=AAPL SETUP=breakout DIRECTION=long \
     ENTRY=100 STOP=97 TARGET=106 SIZE=10 RESULT=pending \
     ./.trading/hooks/PostTrade.sh
   ```

8. Save end-of-day state:

   ```sh
   ./.trading/hooks/EndOfDay.sh
   ```

## Execution discipline

Every trade plan must pass `RISK.md` before any execution checklist is produced.
If a setup fails risk, liquidity, event, or strategy-fit gates, the correct output
is `NO TRADE`.
