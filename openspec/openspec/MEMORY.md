## 2026-12-06 — почему приложения не следовали цветам + Thunar

- Корень: GTK был прибит к `Colloid-Yellow-Light-Gruvbox` (gsettings) + `~/.config/gtk-3.0/settings.ini` симлинк на gruvbox, а `gtk.css` содержал gruvbox-тему поверх DMS. Отсюда жёлтые/светлые приложения.
- Фикс: gtk-theme=Adwaita, gtk.css = только `@import dank-colors.css` (3.0/4.0), settings.ini удалены, цветовая схема из DMS mode через timer (`dms-app-colors-sync.py` ставит Adwaita/Adwaita-dark + color-scheme).
- Firefox: генерируется `~/.cache/dms/firefox-vars.css` (плоские `--md-sys-color-*`, без -moz-pref) и импортируется в userChrome; нужен рестарт Firefox.
- Файловый менеджер: `switch-to-thunar.sh` — ставит Thunar (GTK3, минимализм), удаляет dmsfilemanager + dms-portal-backend, FileChooser=gtk, `$mod+E`→thunar, mime default.
- OpenCode: свой theme "gruvbox" в cli.json, грузит `~/.config/ai.opencode.desktop/square.css`; можно позже сгенерировать DMS-палитру.

