#!/usr/bin/env bash
# PostTrade.sh — fires after every filled order. Logs the fill, updates
# position state, and appends a structured row the journal-analyzer agent
# can consume later.

set -euo pipefail

ROOT="$(cd "$(dirname "$0")/../.." && pwd)"
STATE_DIR="${ROOT}/.trading/state"
LOG_DIR="${ROOT}/.trading/logs"
JOURNAL_DIR="${ROOT}/.trading/journal"
TODAY="$(date -u +%Y-%m-%d)"

mkdir -p "${STATE_DIR}" "${LOG_DIR}" "${JOURNAL_DIR}"

# Expected environment from the broker integration:
#   TRADE_ID, SYMBOL, SIDE, QTY, PRICE, STOP, TARGET, SETUP, NOTES
: "${TRADE_ID:?TRADE_ID required}"
: "${SYMBOL:?SYMBOL required}"
: "${SIDE:?SIDE required}"
: "${QTY:?QTY required}"
: "${PRICE:?PRICE required}"
STOP="${STOP:-}"
TARGET="${TARGET:-}"
SETUP="${SETUP:-unspecified}"
NOTES="${NOTES:-}"

TS="$(date -u +%FT%TZ)"

printf '[posttrade %s] %s %s %s @ %s id=%s setup=%s\n' \
  "${TS}" "${SIDE}" "${QTY}" "${SYMBOL}" "${PRICE}" "${TRADE_ID}" "${SETUP}" \
  | tee -a "${LOG_DIR}/${TODAY}.log"

JOURNAL_FILE="${JOURNAL_DIR}/${TODAY}.ndjson"
jq -n --arg ts "${TS}" \
      --arg id "${TRADE_ID}" \
      --arg sym "${SYMBOL}" \
      --arg side "${SIDE}" \
      --arg qty "${QTY}" \
      --arg price "${PRICE}" \
      --arg stop "${STOP}" \
      --arg target "${TARGET}" \
      --arg setup "${SETUP}" \
      --arg notes "${NOTES}" \
  '{ts:$ts,id:$id,symbol:$sym,side:$side,qty:($qty|tonumber),price:($price|tonumber),stop:($stop|tonumber? // null),target:($target|tonumber? // null),setup:$setup,notes:$notes}' \
  >> "${JOURNAL_FILE}"

echo "${TRADE_ID}" >> "${STATE_DIR}/${TODAY}.fills.txt"
