## 2026-12-06 — live-цвета для OpenCode и Firefox

- OpenCode desktop: запускать только через `~/.scripts/opencode-desktop-styled` — он стартует app с `--inspect` и инжектор `opencode-square.mjs` ставит в main-процесс watcher: `insertCSS`/`removeInsertedCSS` в каждый renderer по изменению `square.css`, затем закрывает inspector. Смена light/dark применяется без рестарта. В CSS добавлены v2-токены (`--v2-background-bg-deep`, слои, `--v2-text-text-muted`, borders, icons) — иначе сайдбар/заголовок оставались светлыми.
- Firefox: цвета живым делает расширение Pywalfox (`browser.theme`), native host установлен (`pywalfox install`), xpi лежит в профиле, pref `toolkit.legacyUserProfileCustomizations.stylesheets=true`. `~/.mozilla/firefox` — симлинк на `~/.config/mozilla/firefox` (иначе pywalfox не находит profiles.ini). userChrome.css теперь только структурный (радиусы 0), без цветов.
- Проверено вживую (toggle light/dark): Thunar/GTK, Cursor, OpenCode desktop, Firefox chrome.
- Скрипт `dms-app-colors-sync.py` перегенерирует pywalfox colors.json и вызывает `pywalfox update`.

