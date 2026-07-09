#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/config.env"
PREROLL_FILE="$SCRIPT_DIR/plex_prerolls.txt"

if [ ! -d "$PREROLL_DIR" ]; then
    echo "ERROR: Preroll directory not found:"
    echo "  $PREROLL_DIR"
    echo
    echo "Please verify PREROLL_DIR in config.env."
    exit 1
fi

echo
echo "🎬 Plex Preroll Pipeline"
echo "========================"
echo

COUNT=0
OUTPUT=""

while IFS= read -r FILE
do
    COUNT=$((COUNT + 1))
done < <(find "$PREROLL_DIR" -maxdepth 1 -type f -iname "*.mp4" | sort -f)

if [ "$COUNT" -eq 0 ]; then
    echo "No .mp4 preroll videos found."
    echo
    echo "Directory:"
    echo "  $PREROLL_DIR"
    echo
    exit 0
fi

echo "Found $COUNT prerolls:"
echo

FIRST=1

while IFS= read -r FILE
do
    BASENAME=$(basename "$FILE")
    echo "  🎞️ $BASENAME"

    if [ $FIRST -eq 1 ]; then
        OUTPUT="$FILE"
        FIRST=0
    else
        OUTPUT="$OUTPUT;$FILE"
    fi
done < <(find "$PREROLL_DIR" -maxdepth 1 -type f -iname "*.mp4" | sort -f)

echo "$OUTPUT" > "$PREROLL_FILE"

echo
echo "Plex preroll string:"
echo
cat "$PREROLL_FILE"
echo
echo "Saved to:"
echo "  $PREROLL_FILE"
echo
