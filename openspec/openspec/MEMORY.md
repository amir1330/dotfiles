## 2026-12-06 — скриншоты на sway: обёртка grim/slurp → Quick Capture

- Причина «не работает»: у Quick Capture на sway не работает свой region-HUD и window capture (в логе: `window capture requires Hyprland, Mango, or niri`), плюс бинд Print был с `--release` и не срабатывал.
- Решение: `~/.config/sway/scripts/qc-shot.sh full|region|window` — grim (полный/регион через slurp/прямоугольник focused-контейнера через swaymsg+jq), затем `dms ipc call quickCapture openImage <png> edit`. Аннотатор плагина работает.
- Бинды: Print = full, `$mod+Shift+s` = window, `$mod+Ctrl+s` = region. Запись — по-прежнему `quickCapture recordToggle`.
- Проверено: Print открывает аннотатор с полным скриншотом.

