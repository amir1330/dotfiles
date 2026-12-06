## 2026-12-06 — мгновенная смена цветов + Nautilus new-window

- Цвета «применялись медленно» из-за таймера `dms-app-colors-sync.timer` (10 с). Добавлен `dms-app-colors.path` (systemd path unit) на `~/.cache/dms/dms-colors.json` и `~/.config/gtk-3.0/dank-colors.css`: сервис запускается сразу по записи. Замер: `color-scheme` меняется за ~0.4 с, Nautilus перекрашивается за ~0.5–1 с. Проверено: фон Nautilus = `surface` из DMS (#fef9eb в светлой), т.е. GTK4 перечитывает user CSS.
- Nautilus — single-instance: `nautilus` без флага переиспользует окно. `nautilus --new-window` открывает новое; `$mod+E` теперь с этим флагом, Ctrl+N тоже новое окно.
- Юниты теперь в `dotfiles/systemd` (stow).

