## 2026-12-06 — чистка: qs-shell удалён

- Удалены `~/projects/qs-shell`, `~/.config/qs-shell`, `~/.config/quickshell/rh`, `qs-shell.service` (+ wants), кэш и лог. `qs-shell.service` disabled ранее.
- dotfiles: `ctl` и `theme-apply` переведены с `qs ipc`/`qs -c rh` на `dms ipc`/`dms run`; README и keybinds — на DMS; скриншот заменён на `screenshots/dms-control-center.png`.
- Проверка: `grep qs-shell` по конфигам пусто (кроме истории в MEMORY), `setup-health` — PASS.
- Осталось только DMS: `~/.local/share/dms`, юнит `dms.service`, конфиг `~/.config/dms`.

