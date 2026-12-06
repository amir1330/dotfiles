## 2026-12-06 — свайп уведомлений + чистка

- Уведомления свайпались не в ту сторону: `NotificationSwipeWheel` для natural scroll использовал `+event.pixelDelta.x`, из-за чего карточка ехала против пальцев. Теперь `-event.pixelDelta.x` (как и для обычного скролла); патч `dotfiles/patches/dms-notification-swipe.patch`. После правки чистить `~/.cache/quickshell/qmlcache` и рестартить dms.
- Удалён забытый `dms-wallpaper-sync.timer/service` от sway (каждые 10 с запускал sway-скрипт на Hyprland).
- DMS логи: `~/.cache/dms.log` (StandardOutput=append), не journal.

