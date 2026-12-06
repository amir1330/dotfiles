#!/usr/bin/env bash
# Replace the DMS file-manager fork with Thunar (minimal GTK3, follows the
# DMS/GTK palette) and remove the DMS file manager + its portal backend.
set -euo pipefail

echo "== Thunar"
sudo pacman -S --needed --noconfirm thunar thunar-volman tumbler gvfs gvfs-mtp

echo "== remove DMS file manager + portal backend"
dms plugins uninstall dmsfilemanager 2>/dev/null || true
systemctl --user disable --now dms-portal-backend.service 2>/dev/null || true
cd "$HOME/dotfiles"
stow -D dms-portal applications 2>/dev/null || true

echo "== portals: GTK picker"
cat > "$HOME/dotfiles/xdg-portal/.config/xdg-desktop-portal/portals.conf" <<'EOF'
[preferred]
default=hyprland;gtk
org.freedesktop.impl.portal.FileChooser=gtk
org.freedesktop.impl.portal.OpenURI=gtk
org.freedesktop.impl.portal.ScreenCast=hyprland
org.freedesktop.impl.portal.Screenshot=hyprland
EOF

echo "== default file manager"
xdg-mime default thunar.desktop inode/directory

echo "== Hyprland bind: mod+E -> thunar"
python3 - <<'PY'
p = '/home/amir1330/dotfiles/hypr/.config/hypr/hyprland.lua'
s = open(p).read()
s = s.replace('hl.bind(mod .. " + E", hl.dsp.exec_cmd("dms ipc call dmsFileManager open " .. (os.getenv("HOME") or "~")))',
              'hl.bind(mod .. " + E", hl.dsp.exec_cmd("thunar"))')
open(p, 'w').write(s)
PY
hyprctl reload >/dev/null 2>&1 || true
systemctl --user restart xdg-desktop-portal 2>/dev/null || true
systemctl --user restart dms 2>/dev/null || true

echo "Done: Thunar is the only file manager; pickers use the GTK dialog."
