#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/config.env"

STATE_FILE="$SCRIPT_DIR/.prerolls_state"
CURRENT_FILE="$SCRIPT_DIR/.prerolls_current"

find "$PREROLL_DIR" -maxdepth 1 -type f -iname "*.mp4" -exec ls -l {} \; | sort -f > "$CURRENT_FILE"

if [ ! -f "$STATE_FILE" ]; then
    cp "$CURRENT_FILE" "$STATE_FILE"
    "$SCRIPT_DIR/generate_prerolls.sh"
    "$SCRIPT_DIR/update_plex_prerolls.sh"    
    exit 0
fi

if cmp -s "$CURRENT_FILE" "$STATE_FILE"; then
    exit 0
fi

echo "Preroll changes detected."

cp "$CURRENT_FILE" "$STATE_FILE"

"$SCRIPT_DIR/generate_prerolls.sh"
"$SCRIPT_DIR/update_plex_prerolls.sh"

echo "Plex updated successfully."
