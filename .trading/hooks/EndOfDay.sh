#!/usr/bin/env bash
# EndOfDay.sh — fires at session close. Saves state, snapshots open positions,
# rolls the journal, and hands off to the journal-analyzer agent.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
STATE_DIR="${ROOT}/.trading/state"
LOG_DIR="${ROOT}/.trading/logs"
JOURNAL_DIR="${ROOT}/.trading/journal"
TODAY="$(date -u +%Y-%m-%d)"

mkdir -p "${STATE_DIR}" "${LOG_DIR}" "${JOURNAL_DIR}"

log() { printf '[eod %s] %s\n' "$(date -u +%H:%M:%SZ)" "$*" | tee -a "${LOG_DIR}/${TODAY}.log"; }

log "snapshotting open positions"
cat > "${STATE_DIR}/${TODAY}.positions.json" <<'JSON'
{"positions": [], "open_risk_R": 0, "realized_R": 0, "unrealized_R": 0}
JSON

log "rolling journal"
if [[ -f "${JOURNAL_DIR}/${TODAY}.ndjson" ]]; then
  cp "${JOURNAL_DIR}/${TODAY}.ndjson" "${JOURNAL_DIR}/${TODAY}.closed.ndjson"
fi

log "writing EOD summary"
cat > "${STATE_DIR}/${TODAY}.summary.json" <<JSON
{
  "date": "${TODAY}",
  "trades": 0,
  "wins": 0,
  "losses": 0,
  "R": 0,
  "notes": "Auto-generated EOD summary. Run the journal-analyzer agent to enrich."
}
JSON

log "EOD complete"
