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
    # Draw every window as a clickable box; slurp -r snaps to them.
    boxes="$(swaymsg -t get_tree | jq -r '
      .. | objects
      | select(.pid? != null and .visible? == true and .rect?
               and .rect.width > 20 and .rect.height > 20)
      | [.rect.x, .rect.y, .rect.width, .rect.height] | @tsv' \
      | awk -F'\t' '{printf "%d,%d %dx%d\n", $1, $2, $3, $4}')"
    [ -n "$boxes" ] || exit 0
    geom="$(printf '%s\n' "$boxes" | slurp -r -b 00000066 -d)" || exit 0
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

dms ipc call quickCapture openImage "$file" edit >/dev/null

# The annotator is a normal toplevel; sway would tile it. Float and center it.
(sleep 0.6; swaymsg '[title="Quick Capture"] floating enable, move position center' >/dev/null 2>&1) &
exit 0
