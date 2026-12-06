#!/usr/bin/env bash
# Restore Sway as the greetd default and hand the lid back to sway's scripts.
set -euo pipefail

sudo sed -i \
    's#--sessions /usr/share/wayland-sessions --cmd Hyprland#--cmd sway#' \
    /etc/greetd/config.toml

sudo mkdir -p /etc/systemd/logind.conf.d
sudo tee /etc/systemd/logind.conf.d/lid.conf >/dev/null <<'EOF'
[Login]
HandleLidSwitch=ignore
EOF

echo "Sway restored as the default greetd session."
