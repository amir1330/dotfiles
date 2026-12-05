## 2026-12-06 — компактный тулбар аннотатора

- Полный тулбар Quick Capture ~1130 px: в окне на маленький кроп кнопки обрезались. Полный ряд физически не влезает в 360 px, поэтому для floating-окна сделан `compactMode` в `components/toolbar/QuickCaptureToolbar.qml`: [текущий инструмент → сетка инструментов] [More Tools] [цвет → палитра] [толщина → слайдер] [undo] [save] [close], всё в поповерах.
- `QuickCaptureModal.qml`: `_compactToolbar = floatingMode`, `_minModalW = 360` для floating; overlay-режим по-прежнему с полным тулбаром.
- С полного тулбара убраны редкие инструменты (line, ellipse, stamp, spotlight, callout) — остаются на хоткеях; на панели 7: pen, arrow, rect, text, pixelate, redact, highlighter.
- Проверено: кроп 200x150 → окно 360x260, все кнопки на месте, поповеры инструментов/палитры/толщины открываются; 1908x1146 → 1824x1100; хоткей «4» переключает инструмент.
- Патч: `dotfiles/patches/quickcapture.patch` + README; мёртвые `qc-shot.sh`/`qc-pick.py` удалены.

