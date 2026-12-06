# DMS File Manager — отдельное окно (форк)

Оригинал: `dmsfilemanager` (desktop-widget). Патч превращает плагин в
`composite` с daemon-компонентом, который открывает тот же браузер в
плавающем окне и принимает путь.

## Что добавлено

- `FileManagerDaemon.qml` — IPC `dmsFileManager open <path>`, `pick <path> <outfile>`, `close`;
- `FileManagerWindow.qml` — `DFloatingWindow` 1100×720, Esc закрывает;
- `DmsFileManager.qml` — `startPath`, `pickMode`, `pathPicked`, навигация по
  переданному пути без сохранения его как папки виджета;
- `plugin.json` → `type: composite`, components widget+daemon.

## Установка

```bash
dms plugins install dmsfilemanager
cd ~/.config/dms/plugins/dmsfilemanager
git apply ~/dotfiles/patches/dms-filemanager-window.patch
systemctl --user restart dms
```

Desktop entry (stow-пакет `applications`):

```
~/.local/share/applications/dms-filemanager.desktop
Exec=dms ipc call dmsFileManager open %f
```

Сделать файловым менеджером по умолчанию:

```bash
xdg-mime default dms-filemanager.desktop inode/directory
```

Окно плавающее и по центру через правило Hyprland:

```lua
hl.window_rule({ match = { class = "^(dev.duxlabs.shell)$", title = "^(Files|Select a file)$" }, float = true, center = true, size = "1100 720" })
```

## Статус

- файловый менеджер системы: да (`xdg-open`, mime `inode/directory`);
- файловый пикер: пока нет — нужен отдельный portal-backend
  (`org.freedesktop.impl.portal.FileChooser`), который вызывает
  `dms ipc call dmsFileManager pick`.

## File picker (portal backend)

`dotfiles/dms-portal/` содержит:

- `.local/bin/dms-portal-backend` — `org.freedesktop.impl.portal.desktop.dms`
  (FileChooser), вызывает `dms ipc call dmsFileManager pick`;
- `.local/share/xdg-desktop-portal/portals/dms.portal`;
- `.local/share/dbus-1/services/...service`;
- `.config/systemd/user/dms-portal-backend.service` (включён в graphical-session).

`portals.conf`: `org.freedesktop.impl.portal.FileChooser=dms`.

Проверено: `FileChooser.OpenFile` → окно DMS → выбор файла → ответ
`(0, {"uris": ["file:///..."]})`. Esc/закрытие → `(1, {})`.

Ограничение: `SaveFile`/`SaveFiles` и `directory=true` пока используют тот же
выбор файла (новое имя не вводится).

## UI pass (24-й год)

- окно 1200×800, содержимое масштабировано 1.15;
- `surfaceColor: Theme.surfaceContainer` (окно непрозрачное, без «стекла»);
- StyledRect без внешнего отступа/радиуса (нет лишней рамки-карточки);
- `border_size=0` в правиле Hyprland, `borderOpacity=0`;
- все `duration` в QML = 0 (никаких анимаций навигации/появления);
- `showFullPath` читается из настроек, путь сверху (headerPosition=top, высота 26);
- делегаты берут `Theme.surfaceText`/`Theme.primary` (раньше был жёстко белый текст —
  на светлой теме иконки/подписи были невидимы);
- `cellSize=120`, подписи +5/+6, `Text.Wrap` (без рванья слов);
- `popupColor` по умолчанию — тема (был фиолетовый `#3E2A4D`), попап шире (280).
