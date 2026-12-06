## 2026-12-06 — цвета приложений: Cursor/OpenCode/GTK

- Корень: GTK был прибит к Colloid-Yellow-Light-Gruvbox (gsettings + settings.ini симлинк), поэтому все GTK-приложения игнорировали DMS. Теперь Adwaita + только dank-colors.css, settings.ini удалены; таймер `dms-app-colors-sync` ставит Adwaita/Adwaita-dark + color-scheme по `dms-colors.json`.
- Cursor: в `~/.config/Cursor/User/settings.json` генерируются `workbench.colorCustomizations` из DMS (editor/sidebar/activity/status/tabs/terminal/buttons), темы Default Light/Dark Modern + autoDetectColorScheme.
- OpenCode: `~/.config/ai.opencode.desktop/square.css` перегенерируется (semantic CSS vars: background-base, color-surface-base, text-base, border-weak-base, primary...). Инжектор `~/.scripts/opencode-desktop-styled` читает его при старте, нужен рестарт OpenCode.
- Firefox: импорт `~/.cache/dms/firefox-vars.css` (без -moz-pref), нужен рестарт Firefox.
- DMS file manager плагин удалён, dms-portal-backend выключен/удалён, FileChooser=gtk; `$mod+E` → thunar (поставить: `~/dotfiles/scripts/switch-to-thunar.sh`).

