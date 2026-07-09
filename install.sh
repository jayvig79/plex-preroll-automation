#!/bin/bash

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
CONFIG_FILE="$SCRIPT_DIR/config.env"
CONFIG_EXAMPLE="$SCRIPT_DIR/config.env.example"

echo
echo "Plex Preroll Automation Installer"
echo "================================="
echo

if ! command -v curl >/dev/null 2>&1; then
    echo "ERROR: curl is required but was not found."
    exit 1
fi

if [ ! -f "$CONFIG_EXAMPLE" ]; then
    echo "ERROR: config.env.example not found."
    exit 1
fi

if [ -f "$CONFIG_FILE" ]; then
    echo "Existing config.env detected."
    read -p "Use existing configuration? (Y/n): " USE_EXISTING

    if [ "$USE_EXISTING" = "n" ] || [ "$USE_EXISTING" = "N" ]; then
        RECONFIGURE="true"
    else
        RECONFIGURE="false"
    fi
else
    RECONFIGURE="true"
fi

if [ "$RECONFIGURE" = "true" ]; then
    echo
    read -p "Preroll folder path: " PREROLL_DIR
    read -p "Plex server URL (example: http://192.168.1.100:32400): " PLEX_URL
    read -s -p "Plex token: " PLEX_TOKEN
    echo

if [ -z "$PREROLL_DIR" ] || [ -z "$PLEX_URL" ] || [ -z "$PLEX_TOKEN" ]; then
    echo
    echo "ERROR: PREROLL_DIR, PLEX_URL, and PLEX_TOKEN are required."
    echo "Configuration was not saved."
    exit 1
fi

    cat > "$CONFIG_FILE" <<EOF
# Plex Preroll Automation configuration

PREROLL_DIR="$PREROLL_DIR"
PLEX_URL="$PLEX_URL"
PLEX_TOKEN="$PLEX_TOKEN"
EOF

    echo
    echo "Configuration saved to:"
    echo "  $CONFIG_FILE"
else
    echo "Using existing config.env"
fi

chmod +x "$SCRIPT_DIR"/*.sh

echo
read -p "Generate preroll list now? (Y/n): " RUN_GENERATE
if [ "$RUN_GENERATE" != "n" ] && [ "$RUN_GENERATE" != "N" ]; then
    "$SCRIPT_DIR/generate_prerolls.sh"
fi

echo
read -p "Update Plex now? (Y/n): " RUN_UPDATE
if [ "$RUN_UPDATE" != "n" ] && [ "$RUN_UPDATE" != "N" ]; then
    "$SCRIPT_DIR/update_plex_prerolls.sh"
fi

echo
read -p "Would you like instructions for enabling automatic folder monitoring with cron? (Y/n): " SHOW_CRON

if [ "$SHOW_CRON" != "n" ] && [ "$SHOW_CRON" != "N" ]; then
    echo
    echo "Add the following cron entry:"
    echo
    echo "*/5 * * * * $SCRIPT_DIR/watch_prerolls.sh >/dev/null 2>&1"
    echo
    echo "Example:"
    echo "  crontab -e"
    echo
    echo "Paste the line above, save, and reload cron if required by your platform."
fi

echo
echo "================================="
echo "Installation complete!"
echo
echo "Your Plex Preroll Automation project is ready."
echo
echo "Configuration:"
echo "  $CONFIG_FILE"
echo
echo "Thank you for using Plex Preroll Automation!"
echo