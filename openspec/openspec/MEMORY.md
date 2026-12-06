## 2026-12-06 — DMS Files как единственный файловый менеджер

- `$mod+E` в Hyprland/Sway открывает `dms ipc call dmsFileManager open`, не nautilus; sway preload-скрипт удалён.
- Portal: `portals.conf` → `FileChooser=gtk`, ScreenCast/Screenshot=hyprland, default=hyprland;gtk. Systemd user env XDG_CURRENT_DESKTOP=Hyprland (иначе портал думал, что это sway, и открывал Nautilus-пикер).
- GTK-пикер плавает 980x680 (window_rule class xdg-desktop-portal-gtk).
- Осталось: `sudo pacman -Rns nautilus` (удалит и xdg-desktop-portal-gnome) — без пароля не смог. После удаления файловый менеджер один — DMS Files.
- FileChooser пока GTK-диалог; DMS-стиль пикера = этап 2 (portal-backend).

