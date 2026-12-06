## 2026-12-06 — DMS File Manager как системный (форк)

- Плагин `dmsfilemanager` — форк: type composite, daemon `FileManagerDaemon.qml` + `FileManagerWindow.qml` (DFloatingWindow 1100x720, Esc закрывает), IPC `dmsFileManager open|pick|close`.
- В `DmsFileManager.qml`: `startPath`, `pickMode`, `pathPicked`; `navigateToFolder(path, persist=false)` чтобы окно не меняло папку виджета; `execFile` в pick-режиме возвращает путь.
- Desktop entry `applications/.local/share/applications/dms-filemanager.desktop` (`Exec=dms ipc call dmsFileManager open %f`), mime default inode/directory. Проверено `xdg-open ~/Downloads`.
- `pick` пишет выбранный путь в файл результата — задел под portal-backend. Системный file picker пока GTK/gnome: нужен этап 2 (`org.freedesktop.impl.portal.FileChooser`).
- Патч: `dotfiles/patches/dms-filemanager-window.patch` + README; правило Hyprland для окна Files в hyprland.lua.

