## 2026-12-06 — GTK4 live-палитра + квадратный Quick Capture

- Nautilus/GTK4 не перечитывает `~/.config/gtk-4.0/gtk.css` при смене палитры в том же режиме (gtk-theme toggle не помогает). Работает только смена `color-scheme`: в `reload_running_apps` добавлен флип `default ↔ prefer-dark` на 50 мс (в пределах 750 мс settle-окна DMS, режим не переключается). Проверено: фон Nautilus = `surface_container_low` новой палитры через ~1 с.
- Quick Capture: DMS `radiusMode=fixed`, `fixedRadius=0` (записано в `~/.config/dms/settings.json`), плюс пропатчены оставшиеся `height/2`/`pillR` в `components/bar/CaptureMenu|CaptureLauncherModal|CaptureDetail`, `M3E.iconPillRadius`, `CaptureMenuItem.hoverR`. Виджет полностью без скруглений; патч обновлён в `dotfiles/patches/quickcapture.patch`.
- После патча плагина чистить `~/.cache/quickshell/qmlcache` и рестартить dms.

