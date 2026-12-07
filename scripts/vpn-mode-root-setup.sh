#!/usr/bin/env bash
# Installs vpn-mode + a polkit rule so the desktop user can start/stop the VPN
# units without sudo or a password prompt. Hysteria2 stays the boot default.
set -euo pipefail
[ "$(id -u)" -eq 0 ] || { echo "run as root" >&2; exit 1; }
install -m 755 "$(dirname "$0")/vpn-mode" /usr/local/bin/vpn-mode

install -d -m 755 /etc/polkit-1/rules.d
cat > /etc/polkit-1/rules.d/50-vpn-switch.rules <<'RULE'
// Allow the desktop user to start/stop the VPN units without authentication.
polkit.addRule(function(action, subject) {
    if (action.id !== "org.freedesktop.systemd1.manage-units")
        return;
    if (subject.user !== "amir1330")
        return;
    var unit = action.lookup("unit");
    if (unit === "sing-box.service" || unit === "awg-quick@awg0.service")
        return polkit.Result.YES;
});
RULE
chmod 644 /etc/polkit-1/rules.d/50-vpn-switch.rules
rm -f /etc/sudoers.d/vpn-mode

systemctl enable sing-box >/dev/null 2>&1 || true
systemctl disable awg-quick@awg0 >/dev/null 2>&1 || true
systemctl reload polkit 2>/dev/null || systemctl restart polkit
echo "vpn-mode installed (polkit, no sudo)"
