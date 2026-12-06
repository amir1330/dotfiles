## 2026-12-06 — Esc в попаутах, цвета приложений от DMS, обои при рестарте

- Esc: даш/контрол-центр не закрывались, т.к. `DPopoutHost` отключает focusHelper при `contentHandlesKeys: true`. Патч установленного шелла: `Keys.onPressed` на `contentContainer` (контент получает Esc первым, иначе `root.close()`). Патч: `dotfiles/patches/dms-shell-esc.patch` (+README). Модалки (launcher и т.п.) уже работали.
- Цвета: DMS matugen пишет `kitty/dank-theme.conf`, `gtk-3/4.0/dank-colors.css`, `dms/firefox.css`. Подключил: kitty `include dank-theme.conf` (вместо gruvbox current-theme), GTK import dank-colors.css, Firefox userChrome переписан на `--md-sys-color-*` (в профиле `user.js`: `userChrome.theme-material=true`). Firefox требует рестарта.
- Терминал: DMS генерирует тему под текущий режим (light/dark); `themeMode` сейчас light (`dms ipc call theme toggle` переключает).
- Обои при рестарте: sway `output * bg` указывал на старый статичный файл. Скрипт `sway/scripts/dms-wallpaper-sync.sh` + systemd timer (`dms-wallpaper-sync.timer`, 10 c) держат фон sway = текущим обоям из `~/.local/state/dms/session.json`.
- `$mod+N` → `dms ipc call dash toggle overview` (Dank Dash); `$mod+Shift+W` остался на wallpapers.

