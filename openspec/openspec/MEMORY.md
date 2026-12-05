## 2026-12-06 — перешли на готовый DMS (Dux Modular Shell)

- Поставили портативно без sudo: `~/.local/share/dms` (bin/dms + dms/ QML), `~/.local/bin/dms`; версия 2.1.2 из `dms-full-amd64.tar.gz`.
- Юнит `~/.config/systemd/user/dms.service` (`dms run --session`), enabled. `qs-shell.service` выключен, старый самописный шелл не запущен.
- Sway: `$mod+d` лаунчер, `$mod+z` control-center, `$mod+v` клипборд, `$mod+Shift+w` обои, `$mod+Shift+d` spotlight-bar, `$mod+,` настройки, `$mod+/` шпаргалка; яркость/звук/микрофон — `dms ipc` (свой OSD).
- DMS сам определил sway через `SWAYSOCK`; тема переключена на light. Конфиг: `~/.config/dms`, состояние `~/.local/state/dms`.
- Обновление: скачать новый `dms-full-amd64.tar.gz` с релизов `duxlabs-dev/dux-shell` и заменить `~/.local/share/dms`.

