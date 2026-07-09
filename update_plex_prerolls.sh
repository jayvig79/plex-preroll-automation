#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/config.env"

PREROLL_FILE="$SCRIPT_DIR/plex_prerolls.txt"

if [ ! -f "$PREROLL_FILE" ]; then
    echo "ERROR: Preroll file not found:"
    echo "  $PREROLL_FILE"
    exit 1
fi

PREROLL_VALUE=$(cat "$PREROLL_FILE")

if [ -z "$PREROLL_VALUE" ]; then
    echo "ERROR: Preroll file is empty."
    exit 1
fi

ENCODED_PREROLL_VALUE=$(printf "%s" "$PREROLL_VALUE" | sed 's/;/%3B/g')

curl -s -X PUT \
"$PLEX_URL/:/prefs?CinemaTrailersPrerollID=$ENCODED_PREROLL_VALUE&X-Plex-Token=$PLEX_TOKEN" \
>/dev/null

echo "Plex preroll setting updated."
