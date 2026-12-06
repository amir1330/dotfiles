## 2026-12-07 — новый kitty открывался развёрнутым

- Причина: `~/.cache/kitty/main.json` хранил `"window-state": "maximized"` (kitty `remember_window_size yes` запоминает и состояние maximize/lодно окно было развёрнуто). Новые терминалы просили maximize → Hyprland `fullscreen=1`.
- Исправление: состояние сброшено в `normal`, в `kitty.conf` добавлено `remember_window_size no` (на тайлинге размер всё равно решает компоновщик).

