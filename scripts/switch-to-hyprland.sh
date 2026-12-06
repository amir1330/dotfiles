#!/usr/bin/env bash
# One-shot switch: install the Hyprland ecosystem and make it the default
# greetd session, keeping Sway selectable for rollback.
set -euo pipefail

echo "== packages"
sudo pacman -S --needed --noconfirm \
    hyprland hypridle hyprlock hyprpaper hyprsunset hyprshutdown hyprpicker

echo "== greetd: session list with Hyprland as default"
sudo sed -i \
    's#--cmd sway#--sessions /usr/share/wayland-sessions --cmd Hyprland#' \
    /etc/greetd/config.toml

echo "== lid: suspend on close (hypridle locks before sleep)"
sudo mkdir -p /etc/systemd/logind.conf.d
sudo tee /etc/systemd/logind.conf.d/lid.conf >/dev/null <<'EOF'
[Login]
HandleLidSwitch=suspend
EOF

echo "== done. Log out; the greeter now lists Hyprland (default) and Sway."
echo "   Rollback: ./rollback-to-sway.sh"
