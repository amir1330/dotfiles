# Quick Capture (DMS plugin) — патчи

Плагин лежит в `~/.config/dms/plugins/quickCapture` (symlink в
`.repos/<hash>/quickCapture`). `dms plugins update` перезапишет правки —
после обновления применить заново:

```bash
cd ~/.config/dms/plugins/.repos/*/
git apply ~/dotfiles/patches/quickcapture-ru-scan.patch
systemctl --user restart dms
```

Что внутри:

- **RU-раскладка.** `Helpers.shortcutToken(key, qt, scanCode)` получает
  `event.nativeScanCode`, поэтому хоткеи инструментов (E, R, O, …) и
  `Ctrl+S` работают при русской раскладке: физическая клавиша важнее
  символа.
- **Размер окна аннотатора.** Quickshell `FloatingWindow` держит размер,
  с которым surface был замаплен, и игнорирует изменения `width`/
  `implicitWidth` после показа. Поэтому окно теперь показывается только
  после того, как `bgSizeProbe` декодировал скриншот, и сразу считается
  от размера картинки (`_bgSourceW/H`) с минимумом 360×260. Маленький
  кроп открывается маленьким окном по центру, большой — до 95% экрана.
