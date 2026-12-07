#!/usr/bin/env bash
# Installs the vpn-mode helper + passwordless sudo entry, and makes Hysteria2
# the default tunnel at boot (AmneziaWG stays available on demand).
set -euo pipefail
[ "$(id -u)" -eq 0 ] || { echo "run as root" >&2; exit 1; }
install -m 755 "$(dirname "$0")/vpn-mode" /usr/local/bin/vpn-mode
printf 'amir1330 ALL=(root) NOPASSWD: /usr/local/bin/vpn-mode\n' > /etc/sudoers.d/vpn-mode
chmod 440 /etc/sudoers.d/vpn-mode
visudo -cf /etc/sudoers.d/vpn-mode
systemctl enable sing-box >/dev/null 2>&1 || true
systemctl disable awg-quick@awg0 >/dev/null 2>&1 || true
echo "vpn-mode installed"
