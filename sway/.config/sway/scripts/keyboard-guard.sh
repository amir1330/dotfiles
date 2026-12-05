#!/usr/bin/env bash
# Safety net: never leave the laptop without a usable keyboard.
# If the internal keyboard was disabled but no external one is present
# (or the lid is closed), re-enable it. Works while the screen is locked too.
KBD="$HOME/.config/rh-shell/scripts/kbdtoggle.sh"
EXT="$HOME/.config/rh-shell/scripts/kbd-external-count.sh"
INTERNAL="1:1:AT_Translated_Set_2_keyboard"

lid_state() {
  if [[ -n "${LID_STATE_FILE:-}" ]]; then
    awk '/state:/{print $2}' "$LID_STATE_FILE" 2>/dev/null
  else
    awk '/state:/{print $2}' /proc/acpi/button/lid/*/state 2>/dev/null | head -1
  fi
}

last_lid=""

while true; do
  lid=$(lid_state)
  if [[ -n "$lid" && "$lid" != "$last_lid" ]]; then
    if [[ "$lid" == "closed" ]]; then
      sudo -n /usr/local/bin/kbd-wake.sh off >/dev/null 2>&1 || true
    else
      sudo -n /usr/local/bin/kbd-wake.sh on >/dev/null 2>&1 || true
    fi
    last_lid="$lid"
  fi
  if inputs=$(swaymsg -t get_inputs -r 2>/dev/null); then
    state=$(jq -r --arg id "$INTERNAL" \
      '.[] | select(.identifier == $id) | (.libinput.send_events // "enabled")' \
      <<<"$inputs" 2>/dev/null || true)
    if [[ "$lid" == "closed" ]]; then
      # In the bag: internal keyboard stays off (no accidental input/wake).
      if [[ "$state" != "disabled" ]]; then
        "$KBD" off >/dev/null 2>&1 || true
      fi
    elif [[ "$state" == "disabled" ]]; then
      # Lid is open: a keyboard must exist, otherwise the lock screen is a trap.
      ext=$("$EXT" 2>/dev/null || echo 1)
      if [[ "${ext:-1}" -eq 0 ]]; then
        "$KBD" on >/dev/null 2>&1 || true
        notify-send -a keyboard "клавиатура включена" \
          "внешней клавиатуры нет — защита от блокировки" 2>/dev/null || true
      fi
    fi
  fi
  sleep 2
done
