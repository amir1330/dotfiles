## 2026-12-06 — переезд на Hyprland (экосистема, без sway-скриптов)

- Hyprland 0.57: `.conf` больше нет, конфиг `~/.config/hypr/hyprland.lua` (Lua API `hl.*`). Пакет 0.57.2-2 в extra; ещё не установлен.
- `dotfiles/hypr/` (stow): `hyprland.lua` (без анимаций/скруглений/блюра, gaps 6/0, border 4, us/ru, жесты 3-4 пальца через `hl.gesture`), `hypridle.conf` (lock перед сном, без idle-автолока), `hyprlock.conf`, `hyprpaper.conf`.
- Никаких sway-скриптов: лок — hyprlock, сон/крышка — logind `HandleLidSwitch=suspend` + hypridle, свет — hyprsunset, выход — hyprshutdown, раскладка — `hyprctl switchxkblayout`, воркспейсы — `hl.dsp.focus`.
- `dotfiles/scripts/switch-to-hyprland.sh` (пакеты + greetd `--sessions ... --cmd Hyprland` + lid suspend) и `rollback-to-sway.sh`. Требуют пароль sudo.
- Lua-ключи — через подчёркивания (`tap_to_click`), иначе syntax error. Проверено `luac -p`.

