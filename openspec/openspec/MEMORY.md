## 2026-12-06 — чистка фоновых остатков

- Удалён/выключен `npicker.service` (самописный Nautilus FileChooser-бэкенд) и его nautilus-расширение (`nautilus_pick.py` → `.disabled`); теперь пикер только `xdg-desktop-portal-gnome`.
- Остановлен `xdg-desktop-portal-wlr` (на Hyprland не используется; остались gnome/gtk/hyprland).
- Из hyprland.lua убраны: restart `dms-portal-backend` (сервис удалён), автозапуск `hyprpaper` (обои рисует DMS), `blueman-applet` (не установлен), путь к отсутствующему polkit-gnome агенту.
- `keyboard-guard.service` (swaymsg-only) выключен — на Hyprland он ничего не делал.
- `hyprpolkitagent` 0.2.0 на этой сборке падает в SIGSEGV при старте из systemd — автозапуск убран, сервис disabled. GUI-агента авторизации сейчас нет; при необходимости ставить polkit-gnome.
- Осталось намеренно: dms, порталы (gnome/gtk/hyprland), gvfs, keyring, pipewire, hex (диктовка), ydotool (если не нужен — `systemctl --user disable --now ydotool`), libinput-gestures, hypridle/hyprsunset/udiskie.

