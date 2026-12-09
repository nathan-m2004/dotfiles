#!/usr/bin/env bash
set -euo pipefail

LOG_DIR="${XDG_CACHE_HOME:-$HOME/.cache}/swaync"
LOG_FILE="$LOG_DIR/inspector.log"
mkdir -p "$LOG_DIR"

timestamp="$(date '+%Y-%m-%d %H:%M:%S')"
app="${SWAYNC_APP_NAME:-unknown}"
urgency="${SWAYNC_URGENCY:-unknown}"
summary="$(printf '%s' "${SWAYNC_SUMMARY:-}" | tr '\n\r' '  ')"
body="$(printf '%s' "${SWAYNC_BODY:-}" | tr '\n\r' '  ')"

printf '%s | app=%s | urg=%s | summary=%s | body=%s\n' \
    "$timestamp" "$app" "$urgency" "$summary" "$body" >> "$LOG_FILE"

# Mantém apenas as últimas 100 entradas
if [ "$(wc -l < "$LOG_FILE")" -gt 120 ]; then
    tail -n 100 "$LOG_FILE" > "${LOG_FILE}.tmp" && mv "${LOG_FILE}.tmp" "$LOG_FILE"
fi
