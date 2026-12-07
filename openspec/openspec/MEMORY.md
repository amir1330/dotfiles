## 2026-12-07 — виджет клавиатуры + live kitty

- Плагин `internalKeyboard` больше не добавляется в бар автоматически: composite (daemon+widget), добавляется через выбор виджетов бара.
- Безопасность в daemon: при блокировке DMS (`IdleService.isShellLocked`), закрытой крышке или отсутствии внешней клавиатуры (`external-kbd.sh`: by-path `*-event-kbd` кроме i8042 + /proc fallback) внутренняя клавиатура включается сама (`internal-kbd on`). Проверено: с выключенной клавиатурой и без внешней она вернулась за ~1 с.
- Kitty: set-colors теперь по всем сокетам `/tmp/kitty-<pid>`; фон/ANSI live.
- Root-хелпер `/usr/local/bin/internal-kbd` + sudoers, установочный скрипт в `dotfiles/scripts/internal-kbd-root-setup.sh`.

