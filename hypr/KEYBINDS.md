# Hyprland keybinds (minimal, Sway-compatible)

`$mod` = Super. Config: `~/.config/hypr/hyprland.lua` (Hyprland 0.57+ is Lua-only).

| Key | Action |
|---|---|
| `$mod+T` | kitty |
| `$mod+Q` | close window |
| `$mod+D` | DMS launcher |
| `$mod+Shift+D` | DMS spotlight bar |
| `$mod+B` | qutebrowser |
| `$mod+E` | Files (DMS file manager) |
| `$mod+Z` | DMS control center |
| `$mod+V` | DMS clipboard |
| `$mod+Shift+W` | DMS wallpapers |
| `$mod+N` | DMS dash (overview) |
| `$mod+,` | DMS settings |
| `$mod+/` | keybind cheatsheet |
| `$mod+Shift+C` | reload Hyprland config |
| `$mod+Shift+Q` | hyprshutdown |
| `$mod+Alt+L` | hyprlock |
| `$mod+Space` | switch layout (us/ru) |
| `$mod+h/j/k/l`, arrows | focus |
| `$mod+Shift+h/j/k/l`, arrows | move window |
| `$mod+1..0` | workspace 1..10 |
| `$mod+Shift+1..0` | move window to workspace |
| `$mod+Ctrl+h/l` | previous/next workspace |
| `$mod+F` | fullscreen |
| `$mod+Shift+F` | floating toggle |
| `$mod+X` | toggle split (dwindle) |
| `$mod+S` | pseudotile |
| `$mod+W` | toggle group (tabbed-ish) |
| `$mod+Tab` | next window in group |
| `$mod+Ctrl+Shift+N` | hyprsunset 5000K |
| `$mod+Ctrl+Alt+N` | hyprsunset off |
| `$mod+Shift+R` | record screen |
| `$mod+Ctrl+R` | record region |
| `$mod+Shift+S` | screenshot region / window |
| `Print` | screenshot full |
| `$mod+C` | hex dictation |
| 3/4-finger swipe | workspace |

Notes:

- `stacking`/`tabbed` from Sway do not exist; use `$mod+W` groups and `$mod+S` pseudotile.
- Keyboard resize mode (`$mod+R` in Sway) is replaced by `$mod` + right-mouse drag resize.
- Lid close: logind suspends, `hypridle` locks before sleep.
- No idle autolock (same as before).
