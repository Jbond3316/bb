# alerts plugin

Alerts, calendars, and broker integrations. Loaded automatically at session
start when listed in `settings.json → plugins.enabled`.

## What it does

- Polls an economic calendar and writes blackout windows into
  `.trading/state/<today>.calendar.json`.
- Subscribes to price alerts defined in the active watchlist and fires a
  webhook when triggered.
- Provides the `broker.submit`, `broker.cancel`, and `broker.positions`
  bridge used by hooks and skills. Never bypasses the `risk-manager` agent.

## Guarantees

- All outbound orders are rejected unless they carry a `stop` field.
- All outbound orders are tagged with the originating skill name for
  later attribution in the journal.
- During a blackout window, the bridge returns `{"ok": false, "reason":
  "blackout"}` without touching the broker.
