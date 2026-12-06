## 2026-12-06 — свайп воркспейсов без слайда; Hex HUD

- Свайп снова включён, но через `hl.gesture` с lua-функциями (`action = ws_next/ws_prev`, `hl.dsp.focus({workspace="e+1"})`), а не `action="workspace"` — нет 1:1 перетаскивания, переключение по завершении жеста. 3 и 4 пальца, left/right.
- Hex: overlay пропал из-за зависшего `hex.service` («rune: still quitting 888000 ms...») после смены сессии; HUD был layer `hex-hud`. Рестарт сервиса починил, HUD виден (проверено `hyprctl layers` + скрин). Добавил `systemctl --user restart hex.service` в hyprland.start.
- Если lua-action жест не сработает (Hyprland может игнорировать function-action), fallback — libinput-gestures с `hyprctl dispatch workspace`.

