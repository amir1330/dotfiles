#!/usr/bin/env bash
# lid.sh — lid close/open handler (called from sway bindswitch).
# close: lock now + panel off + suspend in 180s if still closed.
# open:  cancel pending suspend + panel back on.
set -u
BIN=~/.config/sway/scripts
KBD="$HOME/.config/rh-shell/scripts/kbdtoggle.sh"
TIMER=lid-suspend.timer

case "${1:-}" in
  close)
    pidof swaylock >/dev/null 2>&1 || "$BIN/lock.sh" &
    # Wait until the lock is up, then mute the internal keyboard for the bag.
    for _ in $(seq 1 20); do
      pidof swaylock >/dev/null 2>&1 && break
      sleep 0.1
    done
    "$KBD" off >/dev/null 2>&1 || true
    sudo -n /usr/local/bin/kbd-wake.sh off >/dev/null 2>&1 || true
    swaymsg output eDP-1 disable 2>/dev/null || true
    systemctl --user stop "$TIMER" 2>/dev/null || true
    systemd-run --user --unit=lid-suspend --on-active=180s systemctl suspend 2>/dev/null || true
    ;;
  open)
    systemctl --user stop "$TIMER" 2>/dev/null || true
    # The lid is open again: the keyboard must work to unlock and to wake.
    "$KBD" on >/dev/null 2>&1 || true
    sudo -n /usr/local/bin/kbd-wake.sh on >/dev/null 2>&1 || true
    swaymsg output eDP-1 enable 2>/dev/null || true
    ;;
esac
