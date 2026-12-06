## 2026-12-06 — mod+F мигание

- Симптом: при fullscreen на один кадр виден фон, т.к. Hyprland прячет top-layer (DMS bar) раньше, чем окно занимает его место; плюс клиенты (Electron) мигают при ресайзе.
- Решение: анимации включены мастером, но все leaf'ы выключены, кроме `windows` и `layers` со speed 0.8 (80 мс, default bezier) — сглаживает переход. `windowsIn/Out`, `workspaces`, `fade`, `border`, `zoomFactor` — off.
- Альтернатива, если 80 мс не устраивает: `hl.dsp.window.fullscreen({ mode = "maximized" })` (бар не прячется, но не edge-to-edge).

