## 2026-12-06 — Hyprland: анимации выключены полностью

- Композитор: `animations.enabled=false`, glow/wobble/snap/blur/shadow off, `render:ctm_animation=0` (fade при CTM). Конфиг `~/.config/hypr/hyprland.lua`.
- DMS (он и есть видимая анимация): `animationDuration/popoutAnimationDuration/modalAnimationDuration/notificationAnimationDuration = 0`, `reduceMotion=true`, `motionEffect=0`, ripple/spring off.
- Мой шелл не видит `HYPRLAND_INSTANCE_SIGNATURE`; для hyprctl задавать `XDG_RUNTIME_DIR=/run/user/1000` + sig из `/run/user/1000/hypr/`.

