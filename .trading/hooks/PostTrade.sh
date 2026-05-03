#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
JOURNAL_DIR="$ROOT_DIR/.trading/journal"
STATE_DIR="$ROOT_DIR/.trading/state"
DATE="$(date -u +%Y-%m-%d)"
LOG_FILE="$JOURNAL_DIR/$DATE.md"

mkdir -p "$JOURNAL_DIR" "$STATE_DIR"

if [[ ! -f "$LOG_FILE" ]]; then
  {
    echo "# Trading Journal - $DATE"
    echo
  } > "$LOG_FILE"
fi

cat >> "$LOG_FILE" <<ENTRY

## Post-trade review

- Time (UTC): $(date -u +%Y-%m-%dT%H:%M:%SZ)
- Instrument: ${SYMBOL:-TODO}
- Setup: ${SETUP:-TODO}
- Direction: ${DIRECTION:-TODO}
- Planned entry / actual entry: ${ENTRY:-TODO}
- Stop / invalidation: ${STOP:-TODO}
- Target / exit logic: ${TARGET:-TODO}
- Position size: ${SIZE:-TODO}
- Result: ${RESULT:-TODO}
- Risk planned: ${RISK:-TODO}
- R multiple: ${R_MULTIPLE:-TODO}
- Rule followed? ${RULE_FOLLOWED:-TODO}
- Mistake or improvement: ${NOTES:-TODO}
- Screenshot/reference: ${REFERENCE:-TODO}
ENTRY

echo "Post-trade journal template appended to $LOG_FILE"
