#!/usr/bin/env bash
# lock-face.sh — start hyprlock if needed, then poke PAM with Enter so Howdy
# starts a face scan immediately (same trick the sway lock used).
set -u

export XDG_RUNTIME_DIR="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
if [ -z "${WAYLAND_DISPLAY:-}" ]; then
    for s in "$XDG_RUNTIME_DIR"/wayland-*; do
        [ -S "$s" ] && WAYLAND_DISPLAY=$(basename "$s") && break
    done
    export WAYLAND_DISPLAY
fi

if ! pgrep -x hyprlock >/dev/null 2>&1; then
    setsid hyprlock >/dev/null 2>&1 &
fi

for _ in $(seq 1 30); do
    pgrep -x hyprlock >/dev/null 2>&1 && break
    sleep 0.1
done

sock="${YDOTOOL_SOCKET:-$XDG_RUNTIME_DIR/.ydotool_socket}"
if [ -S "$sock" ] && command -v ydotool >/dev/null 2>&1; then
    sleep 0.8
    YDOTOOL_SOCKET="$sock" ydotool key 28:1 28:0 >/dev/null 2>&1 || true
fi
