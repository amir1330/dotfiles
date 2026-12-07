## 2026-12-07 — уведомления были не DMS, а SwayNC

- Корень: `org.freedesktop.Notifications` захватил **swaync** (PID с 13:51), поэтому попапы были его стиля: скруглённые, без прогресс-бара, другие цвета. DMS-уведомления при этом не показывались.
- Проверка: `busctl --user status org.freedesktop.Notifications` → owner swaync; после `systemctl --user disable --now swaync` + `pkill swaync` owner стал `qs` (DMS, PID dms).
- `swaync.service` был disabled, но активен (кто-то запустил); замаскирован (`systemctl --user mask swaync`). Для возврата на sway: `systemctl --user unmask swaync`.
- После этого DMS-попапы: палитра DMS, квадратные (radiusMode fixed/0), прогресс-бар таймаута работает (проверено двумя скриншотами).

