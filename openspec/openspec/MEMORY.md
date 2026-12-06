## 2026-12-07 — nvim по палитре DMS

- Раньше nvim использовал gruvbox + watcher на старый `~/.cache/current-theme`. Теперь: плагин `duxlabs-dev/base46`, `colorscheme dms`, lualine theme `dms`.
- DMS-шаблон `matugen/templates/neovim-colors.lua` генерирует `~/.config/nvim/colors/dms.lua` (шимы: требует base46, подставляет `source_color`/`background` и сам перечитывается). Автоматический matugen-worker DMS этот шаблон пропускает, поэтому `dms-app-colors-sync.py` сам рендерит его из `dms-colors.json` (`sync_neovim`), плюс lualine-файл.
- `~/.config/nvim` — stow-пакет `dotfiles/nvim`; generated `colors/`, `lua/lualine/themes/`, `lazy-lock.json` в .gitignore.
- Проверено: смена обоев меняет seed/background в dms.lua, nvim перекрашивается без рестарта.

