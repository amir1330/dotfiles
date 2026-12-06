## 2026-12-06 — file picker в стиле DMS (portal backend)

- Написан `dms-portal-backend` (Python/Gio DBus, `org.freedesktop.impl.portal.desktop.dms`), FileChooser.OpenFile/SaveFile/SaveFiles → `dms ipc call dmsFileManager pick <dir> <out>`; ждёт файл результата, возвращает uri или cancel.
- Плагин: pick-режим, результат в файл, `__CANCEL__` при закрытии/Esc, daemon пересоздаёт окно на каждый показ (скрытый FloatingWindow больше не мапится).
- `portals.conf`: FileChooser=dms; .portal + systemd user unit; запускается из hyprland.start/sway (DBus-активация в этом сьюте не работает).
- Проверено: `FileChooser.OpenFile` → окно DMS → ответ `(0, {"uris":[...]})`; Esc → `(1,{})`. Осталось удалить nautilus (нужен sudo) — пикер уже не от него.
- Ограничения: SaveFile/directory=true используют выбор существующего файла.

