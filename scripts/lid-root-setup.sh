#!/usr/bin/env bash
# One-time root setup: lid policy + internal-keyboard wake + Howdy for hyprlock.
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

# Face unlock in hyprlock: same PAM stack swaylock used.
cat > /etc/pam.d/hyprlock <<'EOF'
# PAM configuration file for hyprlock
auth        optional     pam_exec.so /usr/bin/linux-enable-ir-emitter run --config /home/amir1330/.config/linux-enable-ir-emitter.toml
auth        sufficient   /usr/lib/security/pam_howdy.so
auth        include      login
EOF
chmod 644 /etc/pam.d/hyprlock

systemctl reload systemd-logind 2>/dev/null || systemctl kill -s HUP systemd-logind
echo LID_ROOT_DONE
