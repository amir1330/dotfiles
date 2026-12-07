#!/usr/bin/env bash
# Install the internal-keyboard toggle helper and its sudoers rule.
set -euo pipefail

install -m 755 /home/amir1330/dotfiles/scripts/internal-kbd /usr/local/bin/internal-kbd
cat > /etc/sudoers.d/10-internal-kbd <<'EOF'
amir1330 ALL=(root) NOPASSWD: /usr/local/bin/internal-kbd
EOF
chmod 440 /etc/sudoers.d/10-internal-kbd
visudo -cf /etc/sudoers.d/10-internal-kbd >/dev/null

# old hyprlock face-unlock hack is no longer used
cat > /etc/pam.d/hyprlock <<'PAM'
# PAM configuration file for hyprlock
# the 'login' configuration file (see /etc/pam.d/login)

auth        include     login
PAM
chmod 644 /etc/pam.d/hyprlock

echo KBD_TOGGLE_INSTALLED
