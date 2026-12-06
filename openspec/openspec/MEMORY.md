## 2026-12-06 — OpenCode colors, отступы, анимации

- «Чёрный экран и блёклые цвета» в OpenCode на fullscreen — авто-переключение HDR/профиля монитора: выключены `render:cm_auto_hdr=0`, `render:send_content_type=false` (плюс ctm_animation=0). Анимации снова полностью off (`animations.enabled=false`, без leaf-исключений).
- Отступы: `border_size=0`, `gaps_out=4`, `gaps_in=2` → визуально 4 px и по краям, и между окнами (Hyprland считает gaps_in на сторону), как spacing бара DMS.
- DMS bar сам не ресайзится: layer `dms:bar` всегда 1920x42, alpha 1, autoHide/hideOnFullscreen=false. На fullscreen его прячет Hyprland (top layers), не DMS.

