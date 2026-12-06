## 2026-12-06 — Nautilus + libadwaita пикер, быстрые обои

- Вместо Thunar: `nautilus` (GTK4/libadwaita) + `xdg-desktop-portal-gnome`; `FileChooser=gnome` в portals.conf, default `inode/directory` → org.gnome.Nautilus.desktop, `$mod+E` → nautilus. Thunar удалён вместе с конфигами.
- Пикер файлов теперь libadwaita-диалог (портал запускает окно Nautilus «Files») — совпадает с DMS и меняется light/dark на лету. Firefox уже ходит в портал (`widget.use-xdg-desktop-portal.file-picker=1`).
- Обои: DMS рисует их сам; убран 1s fade (`wallpaperTransition=none` в session.json) и убрано повторное декодирование 4K через hyprpaper на каждую смену палитры. Смена 4K PNG ~0.8s, сплошного цвета ~0.2s.
- Yazi как пикер возможен только через `xdg-desktop-portal-termfilechooser` (AUR) — TUI в kitty, без превью; не ставили.

