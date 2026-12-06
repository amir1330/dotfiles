## 2026-12-06 — динамическая смена цветов во всей системе

- `dms-app-colors-sync.py` по хэшу `dms-colors.json`+`dank-colors.css`: gsettings Adwaita/Adwaita-dark + color-scheme; перезагрузка GTK-приложений (кратковременный toggle темы); `pkill -USR1 kitty`; `hyprctl eval` для цветов рамок Hyprland; hyprpaper; Firefox vars; Cursor colorCustomizations; OpenCode square.css; pywalfox colors + `pywalfox update`.
- Firefox live-цвета требуют расширения Pywalfox (native host установлен через pip, `pywalfox install`); без него — рестарт Firefox.
- OpenCode square.css применяется при старте (инжектор `~/.scripts/opencode-desktop-styled`); Cursor подхватывает settings.json на лету.
- Таймер `dms-app-colors-sync.timer` каждые 10 с.

