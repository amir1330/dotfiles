#!/bin/bash
# Keep sway's own background in sync with the wallpaper DMS is showing, so a
# shell restart does not flash an old picture while the new layer paints.
set -u

STATE="${XDG_STATE_HOME:-$HOME/.local/state}/dms/session.json"
MARKER="${XDG_CACHE_HOME:-$HOME/.cache}/dms/swaybg-current"

[ -r "$STATE" ] || exit 0
wall=$(jq -r '.wallpaperPath // empty' "$STATE" 2>/dev/null)
[ -n "$wall" ] && [ "$wall" != "null" ] && [ -f "$wall" ] || exit 0

last=""
[ -r "$MARKER" ] && last=$(cat "$MARKER" 2>/dev/null)
[ "$wall" = "$last" ] && exit 0

if swaymsg output '*' bg "$wall" fill >/dev/null 2>&1; then
    mkdir -p "$(dirname "$MARKER")"
    printf '%s' "$wall" > "$MARKER"
fi
