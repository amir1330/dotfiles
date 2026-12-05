#!/usr/bin/env bash
# Print how many real external keyboards are currently enabled.
# Filters out pseudo-devices (power/sleep buttons, video bus, ydotool, ...).
INTERNAL="1:1:AT_Translated_Set_2_keyboard"
swaymsg -t get_inputs -r 2>/dev/null |
  jq -r --arg id "$INTERNAL" '
    [ .[]
      | select(.type == "keyboard" and .identifier != $id)
      | select((.libinput.send_events // "enabled") != "disabled")
      | select((.name // "") | test("ydotoold|virtual|button|Video Bus|Intel HID|Sleep|Power|Ideapad"; "i") | not)
    ] | length' 2>/dev/null || echo 1
