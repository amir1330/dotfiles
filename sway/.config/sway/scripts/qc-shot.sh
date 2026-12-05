#!/bin/sh
# qc-shot.sh pick|full|region|window
#
# Capture with sway-native tools, then open the result in Quick Capture's
# annotator. DMS's own region HUD and window capture are not usable on sway.
#
#   pick    one overlay: drag a region or click a window
#   full    whole output
#   region  slurp free selection
#   window  slurp boxes around windows
set -eu

mode="${1:-pick}"
dir="${XDG_CACHE_HOME:-$HOME/.cache}/quick-capture"
mkdir -p "$dir"
file="$dir/shot-$(date +%Y-%m-%d_%H-%M-%S).png"

geom=""

output_info() {
  swaymsg -t get_outputs -r |
    jq -r '[.[] | select(.focused)][0] |
           "\(.name) \(.rect.x) \(.rect.y) \(.rect.width) \(.rect.height)"'
}

window_boxes() {
  swaymsg -t get_tree | jq -r '
    .. | objects
    | select(.pid? != null and .visible? == true and .rect?
             and .rect.width > 8 and .rect.height > 8)
    | "\(.rect.x),\(.rect.y) \(.rect.width)x\(.rect.height)"' |
    awk '!seen[$0]++'
}

case "$mode" in
  full)
    grim "$file"
    ;;
  region)
    geom="$(slurp -b 00000066 -d)" || exit 0
    grim -g "$geom" "$file"
    ;;
  window)
    boxes="$(window_boxes)"
    [ -n "$boxes" ] || exit 0
    geom="$(printf '%s\n' "$boxes" | slurp -r -b 00000066 -d)" || exit 0
    grim -g "$geom" "$file"
    ;;
  pick)
    # Freeze one frame, pick a region or a window on it, crop the same frame.
    read -r out_name ox oy ow oh <<EOF
$(output_info)
EOF
    frame="$dir/frame-$$.png"
    list="$dir/windows-$$.txt"
    grim -o "$out_name" "$frame"
    window_boxes > "$list"

    geom="$(python3 "$(dirname "$0")/qc-pick.py" "$frame" "$list" "$ox" "$oy" "$ow" "$oh")" || {
      rm -f "$frame" "$list"
      exit 0
    }
    [ -n "$geom" ] || { rm -f "$frame" "$list"; exit 0; }

    gx=${geom%%,*}
    rest=${geom#*,}
    gy=${rest%% *}
    size=${geom#* }
    gw=${size%x*}
    gh=${size#*x}
    lx=$((gx - ox))
    ly=$((gy - oy))

    # Crop the frozen frame, not the live screen: no flicker, and the picker
    # is not in the shot.
    magick "$frame" -crop "${gw}x${gh}+${lx}+${ly}" +repage "$file"
    rm -f "$frame" "$list"
    ;;
  *)
    echo "usage: qc-shot.sh pick|full|region|window" >&2
    exit 2
    ;;
esac

dms ipc call quickCapture openImage "$file" edit >/dev/null

exit 0
