## 2026-12-06 — свайп воркспейсов: libinput-gestures

- `hl.gesture` с lua-function action в 0.57.2 не срабатывал (нативный `action="workspace"` работает, но даёт 1:1 слайд). Перешли на libinput-gestures.
- `~/.config/libinput-gestures/hypr.conf`: swipe left/right 3/4 пальца → `hyprctl dispatch workspace e±1`. Без анимации.
- Запуск в `hyprland.start`: `pkill -f '^python3 /usr/bin/libinput-gestures' ; setsid libinput-gestures -c ...` (pkill -x не матчит python-скрипт; `-f` без якоря убивал свой же sh).
- Демон читает тачпад (лог с `PYTHONUNBUFFERED=1`), но фактический свайп ещё не подтверждён пользователем.

