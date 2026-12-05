## 2026-12-06 — починил DMS на Sway (window capture + снап окон в HUD)

- Причина: `GetActiveWindow` в DMS знал только Hyprland/Mango/niri; HUD умел снапить только поповеры DMS.
- Патч исходников 2.1.2: новый `core/internal/screenshot/sway.go` (swaymsg get_tree → focused window + snap targets),case CompositorSway, `fetchShellSnapTargets` добавляет окна Sway.
- Собрал `make -C core build`, заменил `~/.local/share/dms/bin/dms` (бэкап `dms.bak`), сервис перезапущен.
- Теперь: `dms screenshot window` работает (1908x1146), в HUD наведение/клик по окну выбирает окно, drag — регион. Бинды: Print full, `$mod+Shift+s` region, `$mod+Ctrl+s` window — все через `dms ipc call quickCapture ... edit`.
- Патч и инструкция: `dotfiles/patches/dms-sway-2.1.2/`; GTK-пикер `qc-pick.py` больше не используется (можно удалить).

