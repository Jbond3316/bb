#!/usr/bin/env bash
# PreMarket.sh — deterministic routine, fires every trading day before the open.
# Purpose: load market context before the session so every agent/skill has the
# same baseline (calendar, indices, gaps, watchlist).

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
STATE_DIR="${ROOT}/.trading/state"
LOG_DIR="${ROOT}/.trading/logs"
TODAY="$(date -u +%Y-%m-%d)"

mkdir -p "${STATE_DIR}" "${LOG_DIR}"

log() { printf '[premarket %s] %s\n' "$(date -u +%H:%M:%SZ)" "$*" | tee -a "${LOG_DIR}/${TODAY}.log"; }

log "loading economic calendar"
# Intentionally stubbed. Wire this to your data provider of choice.
# The output contract: a JSON file the agents can read.
cat > "${STATE_DIR}/${TODAY}.calendar.json" <<'JSON'
{
  "events": [],
  "blackout_windows": []
}
JSON

log "snapshotting index context (SPY, QQQ, IWM, VIX)"
cat > "${STATE_DIR}/${TODAY}.context.json" <<'JSON'
{
  "indices": {
    "SPY": {"prev_close": null, "premarket": null, "gap_pct": null},
    "QQQ": {"prev_close": null, "premarket": null, "gap_pct": null},
    "IWM": {"prev_close": null, "premarket": null, "gap_pct": null}
  },
  "vix": {"level": null, "delta": null},
  "regime": "unknown"
}
JSON

log "loading watchlist"
cat > "${STATE_DIR}/${TODAY}.watchlist.json" <<'JSON'
{"symbols": []}
JSON

log "premarket ready: ${STATE_DIR}/${TODAY}.*"
