#!/usr/bin/env bash
# lid-hypr.sh — Hyprland lid handler.
# close: lock now, turn the panel off, mute internal-keyboard wake, suspend in 180s.
# open:  cancel the pending suspend, restore panel and keyboard wake.
set -u

TIMER=lid-suspend
KBD_WAKE=${KBD_WAKE:-/usr/local/bin/kbd-wake.sh}
SUSPEND_SECS=${LID_SUSPEND_SECS:-180}

export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
if [ -z "${HYPRLAND_INSTANCE_SIGNATURE:-}" ]; then
    for d in "$XDG_RUNTIME_DIR"/hypr/*; do
        [ -d "$d" ] && HYPRLAND_INSTANCE_SIGNATURE=$(basename "$d")
    done
    export HYPRLAND_INSTANCE_SIGNATURE
fi
if [ -z "${WAYLAND_DISPLAY:-}" ]; then
    for s in "$XDG_RUNTIME_DIR"/wayland-*; do
        [ -S "$s" ] && WAYLAND_DISPLAY=$(basename "$s") && break
    done
    export WAYLAND_DISPLAY
fi

hypr() { hyprctl "$@" >/dev/null 2>&1 || true; }
kbd_wake() { sudo -n "$KBD_WAKE" "$1" >/dev/null 2>&1 || true; }
dpms() { hyprctl dispatch "hl.dsp.dpms(\"$1\")" >/dev/null 2>&1 || true; }
stop_timer() { systemctl --user stop "$TIMER.timer" "$TIMER.service" 2>/dev/null || true; }

lock_now() {
    loginctl lock-session 2>/dev/null || true
    if ! pgrep -x hyprlock >/dev/null 2>&1; then
        setsid hyprlock >/dev/null 2>&1 &
    fi
    for _ in $(seq 1 30); do
        pgrep -x hyprlock >/dev/null 2>&1 && break
        sleep 0.1
    done
}

close_lid() {
    lock_now
    kbd_wake off
    dpms off
    stop_timer
    systemd-run --user --unit="$TIMER" --on-active="${SUSPEND_SECS}s" --collect \
        /usr/bin/systemctl suspend >/dev/null 2>&1 || true
}

open_lid() {
    stop_timer
    kbd_wake on
    dpms on
}

lid_state() {
    awk '/state:/{print $2}' /proc/acpi/button/lid/*/state 2>/dev/null | head -1
}

state=$(lid_state)
if [ -z "$state" ]; then
    echo "lid-hypr: no lid switch found" >&2
    exit 1
fi

[ "$state" = closed ] && close_lid

while sleep 1; do
    cur=$(lid_state)
    [ "$cur" = "$state" ] && continue
    state=$cur
    if [ "$cur" = closed ]; then
        close_lid
    else
        open_lid
    fi
done
