#!/usr/bin/env bash
set -uo pipefail

if ! status=$(playerctl status 2>/dev/null) || [ "$status" = "Stopped" ]; then
    echo '{"text": "", "class": "stopped"}'
    exit 0
fi

artist=$(playerctl metadata artist 2>/dev/null)
title=$(playerctl metadata title 2>/dev/null)
text="${artist:+$artist - }${title}"

case "$status" in
    Playing) icon="" ;;
    Paused)  icon="" ;;
esac

jq -nc --arg text "$icon $text" --arg tooltip "$text" --arg class "${status,,}" \
    '{text: $text, tooltip: $tooltip, class: $class}'
