## 2026-12-07 — mod+space на экране блокировки DMS

- Причина: пока фокус в поле пароля DMS lock, Hyprland не получает `SUPER+Space` (печатаемые клавиши уходят в TextInput), поэтому бинд не срабатывал. F-клавиши при этом доходят (проверено).
- Исправление: в `Modules/Lock/Widgets/LockAuthWidget.qml` в `handleKey` добавлен перехват `Qt.MetaModifier + Qt.Key_Space` → `KeyboardLayoutService.cycle()`; плюс сам бинд в hyprland.lua помечен `locked = true`. Патч: `dotfiles/patches/dms-lock-layout-switch.patch`.
- Проверено на живой блокировке DMS: Russian → English по Super+Space. После обновления DMS патч переприменять.

