## 2026-12-06 — Quick Capture: окно/регион, центр, RU-раскладка

- `$mod+Ctrl+s` теперь выбор окна: `slurp -r` с прямоугольниками всех окон; `$mod+Shift+s` — свободный регион; Print — весь экран.
- Аннотатор `DFloatingWindow` на sway тайлился и стоял справа: добавлен `for_window [title="Quick Capture"] floating enable, move position center` + fallback в qc-shot.sh. Окно по центру, но крупное (размер из modalWidth).
- RU-раскладка: в плагине пропатчен `Helpers.shortcutToken` — сначала маппинг по `nativeScanCode` (24..58 → QWERTY), потом старый switch. Проверено: физическая E в RU выбирает Pixelate, Ctrl+S сохраняет.
- Патч сохранён `~/dotfiles/patches/quickcapture-ru-scan.patch`; `dms plugins update` его перезапишет — переприменять.
- Грабли: runtime `bindsym` без `--release` не заменяет старый бинд с `--release`; нужен `unbindsym` обоих вариантов.

