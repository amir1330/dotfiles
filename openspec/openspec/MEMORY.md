## 2026-12-06 — GTK3 light/dark по DMS (Thunar)

- Причина: имя темы `Adwaita-dark` GTK3 не резолвит (встроенный тёмный вариант доступен только через `GTK_THEME=Adwaita:dark`/prefer-dark). Название падало в светлую Adwaita, поэтому Thunar оставался белым в тёмной теме.
- Решение: пакет `dotfiles/themes` → `~/.themes/Adwaita-dark/gtk-3.0/gtk.css` с `@import url("resource:///org/gtk/libgtk/theme/Adwaita/gtk-dark.css")`; теперь `gtk-theme=Adwaita-dark` реально тёмный.
- `dms-app-colors-sync.py` пишет `~/.config/gtk-3.0/dms-palette.css` с классическими GTK3-ролями (`theme_bg_color`, `theme_base_color`, `theme_selected_bg_color`, `insensitive_*`, `borders`, …) из DMS-палитры; `gtk.css` импортирует `dank-colors.css` + `dms-palette.css`.
- Проверено вживую: Thunar light↔dark с DMS-цветами (кремовый акцент на выделении), без рестарта.

