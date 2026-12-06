#!/usr/bin/env bash
# One-time root setup: lid policy + internal-keyboard wake toggle permission.
set -euo pipefail

install -d -m 755 /etc/systemd/logind.conf.d
cat > /etc/systemd/logind.conf.d/lid.conf <<'EOF'
[Login]
# The user lid-hook (lid-watch.service) locks, waits 3 minutes and suspends.
HandleLidSwitch=ignore
HandleLidSwitchExternalPower=ignore
HandleLidSwitchDocked=ignore
EOF

cat > /etc/sudoers.d/10-kbd-wake <<'EOF'
amir1330 ALL=(root) NOPASSWD: /usr/local/bin/kbd-wake.sh
EOF
chmod 440 /etc/sudoers.d/10-kbd-wake
visudo -cf /etc/sudoers.d/10-kbd-wake >/dev/null

systemctl reload systemd-logind 2>/dev/null || systemctl kill -s HUP systemd-logind
echo LID_ROOT_DONE
