#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/../.." && pwd)"
STATE_DIR="$ROOT_DIR/.trading/state"
TODAY="$(date -u +%F)"
MARKET_CONTEXT="$STATE_DIR/market-context-$TODAY.md"

mkdir -p "$STATE_DIR"

if [[ ! -f "$MARKET_CONTEXT" ]]; then
  cat > "$MARKET_CONTEXT" <<EOF
# Premarket Context - $TODAY

## Index / macro backdrop
- 

## Scheduled events
- 

## Watchlist
- 

## Risk notes
- Daily loss limit from RISK.md remains active.
- Do not trade setups that lack a defined invalidation level.
EOF
fi

printf 'Premarket context ready: %s\n' "$MARKET_CONTEXT"
