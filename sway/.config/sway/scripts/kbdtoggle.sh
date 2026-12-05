#!/usr/bin/env bash
# Internal-keyboard toggle: mute the laptop keyboard while an external board
# sits on top. State via sway libinput send_events, no sudo.
# Usage: kbdtoggle.sh [toggle|on|off]   (no arg: print status)

ID="1:1:AT_Translated_Set_2_keyboard"

state() {
  swaymsg -t get_inputs -r 2>/dev/null \
    | jq -r --arg id "$ID" '.[] | select(.identifier == $id) | .libinput.send_events // "enabled"'
}

cur=$(state)
[[ -z "$cur" ]] && cur="enabled"

case "$1" in
  toggle)
    if [[ "$cur" == "disabled" ]]; then
      swaymsg input "$ID" events enabled >/dev/null
    else
      swaymsg input "$ID" events disabled >/dev/null
    fi
    cur=$(state)
    [[ -z "$cur" ]] && cur="enabled"
    ;;
  on)
    swaymsg input "$ID" events enabled >/dev/null
    cur="enabled"
    ;;
  off)
    swaymsg input "$ID" events disabled >/dev/null
    cur="disabled"
    ;;
esac

if [[ "$cur" == "disabled" ]]; then
  TEXT="kbd"
  TIP=$'<b>internal keyboard OFF</b> (external on top)\nclick to re-enable'
  CLASS="off"
else
  TEXT="kbd"
  TIP=$'<b>internal keyboard ON</b>\nclick to disable for external on top'
  CLASS=""
fi

jq -c -n --arg text "$TEXT" --arg tooltip "$TIP" --arg class "$CLASS" \
  '{text: $text, tooltip: $tooltip, class: $class}'
