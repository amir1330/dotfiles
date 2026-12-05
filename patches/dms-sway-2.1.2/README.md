# DMS 2.1.2 — поддержка Sway

Штатный `dms screenshot window` на Sway отвечает
`window capture requires Hyprland, Mango, or niri`, а регион-HUD не знает
про окна приложений.

Эти файлы добавляют:

- `core/internal/screenshot/sway.go` — разбор `swaymsg -t get_tree`:
  focused-окно и список видимых окон как snap-таргеты;
- `compositor.go` — `case CompositorSway` в `GetActiveWindow`;
- `commands_screenshot.go` — `fetchShellSnapTargets` добавляет окна Sway,
  поэтому HUD подсвечивает окно, клик по нему выбирает окно, а
  протяжка мышью по-прежнему выделяет регион.

## Сборка

```bash
curl -LO https://github.com/duxlabs-dev/dux-shell/releases/download/v2.1.2/dms-source.tar.gz
tar xzf dms-source.tar.gz
cp -r ~/dotfiles/patches/dms-sway-2.1.2/core/* DankMaterialShell-2.1.2/core/
make -C DankMaterialShell-2.1.2/core build
systemctl --user stop dms
cp DankMaterialShell-2.1.2/core/bin/dms ~/.local/share/dms/bin/dms
systemctl --user start dms
```

Проверка:

```bash
dms screenshot window -d /tmp --filename w.png --no-notify --json
```
