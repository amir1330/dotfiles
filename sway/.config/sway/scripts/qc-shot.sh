#!/bin/sh
# qc-shot.sh full|region|window
#
# Capture with grim (sway-native), then open the result in Quick Capture's
# annotator. DMS's own region HUD is not usable on sway, but the annotator is.
set -eu

mode="${1:-region}"
dir="${XDG_CACHE_HOME:-$HOME/.cache}/quick-capture"
mkdir -p "$dir"
file="$dir/shot-$(date +%Y-%m-%d_%H-%M-%S).png"

geom=""
case "$mode" in
  full)
    ;;
  region)
    geom="$(slurp -b 00000066 -d)" || exit 0
    ;;
  window)
    geom="$(swaymsg -t get_tree | jq -r '
      .. | objects | select(.focused? == true and .pid? != null and .rect?)
      | .rect | "\(.x),\(.y) \(.width)x\(.height)"' | head -1)"
    [ -n "$geom" ] || exit 0
    ;;
  *)
    echo "usage: qc-shot.sh full|region|window" >&2
    exit 2
    ;;
esac

if [ -n "$geom" ]; then
  grim -g "$geom" "$file"
else
  grim "$file"
fi

exec dms ipc call quickCapture openImage "$file" edit >/dev/null
