## 2026-12-07 — удалены остатки sway

- Пакеты: sway, swaybg, swayidle, swaylock, swaync, waybar удалены.
- Юниты/конфиги: sway-session.target, keyboard-guard.service, mask swaync, ~/.config/sway, ~/.config/swaylock, libinput sway.conf, sway-portals.conf, кэш swaybg.
- `environment.d/10-desktop.conf` теперь `XDG_CURRENT_DESKTOP=Hyprland` (было sway!); manager env обновлён. Текущая сессия shell всё ещё видит старое значение до релогина; новые процессы — Hyprland.
- Dotfiles: удалены пакеты sway/swaylock, second-display, rollback-to-sway, dms-sway patch, dms.bak, switch-to-hyprland.
- Уведомления теперь у DMS (`org.freedesktop.Notifications` → qs), прогресс-бар и палитра работают. `~/projects/sway-kiosk` не трогал — это пользовательский проект.

