## 2026-12-06 — промпт starship в цветах DMS

- Промпт был жёстко gruvbox: fish брал `~/.local/state/gruvbox/current/starship.toml`, палитра `gruvbox_dark`.
- `dotfiles/scripts/dms-starship-sync.py` читает `~/.cache/dms/dms-colors.json` (mode + colors[mode]) и генерирует `~/.cache/dms/starship.toml`: сегменты на primary/secondary/tertiary/primary_container/surface-container, текст через `on_*`, палитра `dms`. Пропускает запись, если контент не изменился.
- fish `config.fish`: `STARSHIP_CONFIG` → `~/.cache/dms/starship.toml` (fallback на старый gruvbox).
- systemd user timer `dms-starship-sync.timer` (10 c) — рядом с `dms-wallpaper-sync.timer`.

