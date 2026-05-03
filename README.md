# Trading system

A fully-mapped `.trading/` folder structure for running an agent-assisted
trading workflow. Every canonical file the system reads has a home here.

## Layout

```
your-trading-system/
├── RISK.md                     # Core risk rules: max size, drawdown, stop-loss logic
├── RISK.local.md               # Personal risk overrides, not committed
├── .gitignore                  # API keys and local files
├── broker.json                 # Broker API config, must be at root
└── .trading/                   # Complete trading system
    ├── hooks/                  # Deterministic routines, fire every time
    │   ├── PreMarket.sh        # Load market context before the session
    │   ├── PostTrade.sh        # Log fills after execution
    │   └── EndOfDay.sh         # Save state before the market closes
    ├── commands/               # Trading shortcuts, still useful
    │   └── scan.md             # Scan watchlist, rank setups, flag opportunities
    ├── skills/                 # Canonical home for repeatable workflows
    │   ├── breakout/           # Breakout setup detection
    │   └── pullback/           # Pullback and trend continuation logic
    ├── agents/                 # Subagents with isolated context windows
    │   ├── market-researcher.md   # Pulls news, catalysts, market structure
    │   ├── risk-manager.md        # Reviews size, exposure, and downside
    │   └── journal-analyzer.md    # Reviews trades and detects mistakes
    ├── output-styles/          # Custom response formats
    │   └── terse.md            # Trade ideas only, no extra commentary
    ├── plugins/                # First-class trading extensions
    │   └── alerts/             # Alerts, calendars, and broker integrations
    ├── rules/                  # Path-scoped trading rules
    │   └── forex.md            # Loads only for FX workflows
    ├── statusline              # Live trading dashboard config
    ├── settings.json           # Permissions, model settings, risk registry
    └── settings.local.json     # Personal config, gitignored
```

## How the pieces talk to each other

1. **`RISK.md`** is authoritative. Every agent, skill, hook, and plugin reads
   it on load. `RISK.local.md` can only tighten, never loosen.
2. **`broker.json`** at the repo root is the only broker config. API keys
   are pulled from env vars, never stored here.
3. **Hooks** run on a schedule and produce state files under
   `.trading/state/<date>.*.json`. Skills and agents read those files
   instead of making their own API calls — this keeps one source of truth
   per session.
4. **Commands** like `/scan` are thin entry points. They orchestrate
   skills; they don't contain trading logic.
5. **Skills** detect setups and return a structured JSON proposal. They
   never place orders directly.
6. **Agents** run in isolated context windows so their reasoning doesn't
   pollute the main session. `risk-manager` sits between every proposed
   order and the broker.
7. **Plugins** provide the broker bridge, calendar, and alerts. They are
   the only components allowed to touch the network.
8. **Rules** under `.trading/rules/` are path-scoped — `forex.md` loads
   only for FX workflows.

## Getting started

1. Copy `RISK.md` and tune it to your account. Create `RISK.local.md` with
   any **tighter** personal overrides.
2. Fill in `broker.json` with your broker's endpoints. Put the actual
   secrets in environment variables — never commit them.
3. Make the hooks executable (already done on first checkout):

   ```bash
   chmod +x .trading/hooks/*.sh
   ```

4. Dry-run the pre-market hook:

   ```bash
   .trading/hooks/PreMarket.sh
   ```

5. Open the session with `output_style: terse` and the `alerts` plugin
   enabled — both are wired up in `.trading/settings.json`.

## Optional audio challenge dependency

This scaffold does not include audio challenge automation, but any external
captcha or browser workflow that decodes audio challenges must have FFmpeg on
`PATH`. The Python error below means `ffprobe` is missing or not visible to the
process:

```text
Exception: Audio challenge failed: [Errno 2] No such file or directory: 'ffprobe'
```

Install FFmpeg and verify both tools are available:

```bash
ffprobe -version
ffmpeg -version
```

Common installs:

```bash
sudo apt-get update && sudo apt-get install -y ffmpeg
brew install ffmpeg
```

## Ground rules

- Every trade has a hard stop. No exceptions.
- `risk-manager` can reject any trade and its word is final.
- No rule in `RISK.md` is ever loosened at runtime.
- Losses are counted in R, never in dollars.
