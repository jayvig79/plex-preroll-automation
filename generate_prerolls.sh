#!/bin/bash

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
source "$SCRIPT_DIR/config.env"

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
