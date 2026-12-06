## 2026-12-06 — Hyprland 0.57: hyprctl dispatch теперь Lua

- В 0.57 `hyprctl dispatch <args>` парсит аргумент как `hl.dispatch(<args>)`; старые строки (`dispatch workspace e+1`, `dispatch movewindow l`) падают с Lua-ошибкой.
- Правильно: `hyprctl dispatch 'hl.dsp.focus({ workspace = "r+1" })'`, `hl.dsp.window.move({direction="left"})`, `hl.dsp.layout("togglesplit")`, `hl.dsp.window.pseudo()`, `hl.dsp.group.toggle()/next()`.
- libinput-gestures/hypr.conf переписан на Lua-dispatch; свайп 3/4 пальца влево/вправо → r±1, без анимации.
- Все бинды movewindow/togglesplit/pseudo/group переведены на `hl.dsp.*` в hyprland.lua.

