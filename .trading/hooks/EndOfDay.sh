#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
STATE_DIR="$ROOT_DIR/.trading/state"
JOURNAL_DIR="$ROOT_DIR/.trading/journal"
TODAY="$(date -u +%Y-%m-%d)"

mkdir -p "$STATE_DIR" "$JOURNAL_DIR"

{
  echo "# End-of-day state: $TODAY"
  echo
  echo "- UTC closeout: $(date -u +%Y-%m-%dT%H:%M:%SZ)"
  echo "- Daily loss limit reviewed: TODO"
  echo "- Open risk reviewed: TODO"
  echo "- Rule violations: TODO"
  echo "- Lessons: TODO"
} > "$JOURNAL_DIR/$TODAY-eod.md"

cp "$STATE_DIR/market-context-$TODAY.md" "$STATE_DIR/market-context.$TODAY.md" 2>/dev/null || true

echo "End-of-day journal created at .trading/journal/$TODAY-eod.md"
