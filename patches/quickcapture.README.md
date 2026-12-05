# Quick Capture (DMS plugin) — патчи

Плагин лежит в `~/.config/dms/plugins/quickCapture` (symlink в
`.repos/<hash>/quickCapture`). `dms plugins update` перезапишет правки —
после обновления применить заново:

```bash
cd ~/.config/dms/plugins/.repos/*/
git apply ~/dotfiles/patches/quickcapture.patch
systemctl --user restart dms
```

Что внутри:

- **RU-раскладка.** `Helpers.shortcutToken(key, qt, scanCode)` получает
  `event.nativeScanCode`, поэтому хоткеи инструментов (1–4, Q, W, E, …) и
  `Ctrl+S` работают при русской раскладке: физическая клавиша важнее
  символа.
- **Размер окна аннотатора.** Quickshell `FloatingWindow` держит размер,
  с которым surface был замаплен, и игнорирует `width`/`implicitWidth`
  после показа. Окно показывается только когда `bgSizeProbe` декодировал
  скриншот, и сразу считается от размера картинки (`_bgSourceW/H`),
  минимум 360×260. Маленький кроп — маленькое окно по центру, большой —
  до 95% экрана.
- **Компактный тулбар для floating-режима.** Полный тулбар ~1130 px и не
  влезает в маленькое окно (кнопки обрезались). В floating-окне теперь
  один ряд: текущий инструмент (открывает сетку инструментов), «More
  Tools» (OCR, eraser, color picker…), цвет (палитра), толщина
  (слайдер), undo, save, close. В overlay-режиме остаётся полный тулбар.
- **Меньше инструментов на полном тулбаре.** Линия, эллипс, штамп,
  spotlight, callout убраны с панели (остаются на хоткеях): перо,
  стрелка, прямоугольник, текст, пиксель, редакт, маркер.
