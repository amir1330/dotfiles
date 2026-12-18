<h1 align="center">dotfiles</h1>

<p align="center">
  <b>A Hyprland + DankMaterialShell desktop on Arch, managed with GNU Stow.</b>
</p>

<p align="center">
  <a href="https://www.gnu.org/software/stow/"><img src="https://img.shields.io/badge/managed%20with-Stow-8ec07c?logo=gnu&logoColor=ebdbb2&style=for-the-badge&color=282828&labelColor=282828"></a>
  <a href="https://hypr.land/"><img src="https://img.shields.io/badge/WM-Hyprland-458588?style=for-the-badge&color=282828&labelColor=282828"></a>
  <a href="https://github.com/AvengeMedia/DankMaterialShell"><img src="https://img.shields.io/badge/shell-DMS-d79921?style=for-the-badge&color=282828&labelColor=282828"></a>
  <a href="https://archlinux.org/"><img src="https://img.shields.io/badge/OS-Arch-1793d1?style=for-the-badge&color=282828&labelColor=282828&logo=arch-linux&logoColor=1793d1"></a>
</p>

<p align="center">
  <img src="screenshots/desktop.png" alt="Desktop screenshot" width="85%">
</p>

> **NOTE: Screenshots are placeholders.** See the <a href="#screenshots">Screenshots</a> section for capture instructions.

## Features

| Feature | Description |
|---|---|
| **Tiling WM** | Hyprland with DMS bar, dash, launcher, notifications, lock screen and wallpaper. |
| **Theme engine** | DMS dynamic (matugen `scheme-tonal-spot`, Dux palette): palette is derived from the wallpaper and synced to GTK, kitty, Firefox (Material Fox via DMS), Cursor (DMS VSIX), OpenCode, nvim, starship and Hyprland borders. |
| **Keyboard-driven** | Vim-style navigation, workspace switching, and a full screenshot/media keybind set. |
| **Helper scripts** | Firefox launchers, lid handling, OpenCode theming/usage, Moonlight streaming, VPN switching, and self-audit tools. |
| **Self-auditing** | `setup-health`, `setup-inventory`, and `setup-config-coverage` keep the install honest. |
| **Lock-safe** | DMS lock (`dms ipc call lock lock`) — same session, no separate locker. |

## Screenshots

<p align="center">
  <img src="screenshots/dms-control-center.png" alt="Dux Modular Shell: bar + control center" width="60%">
</p>

<p align="center">
  <img src="screenshots/kitty.png" alt="Kitty terminal" width="45%">
</p>

<details>
<summary>How to capture these screenshots</summary>

Capture with DMS Quick Capture (`Print` / `$mod+Shift+S`).

It will write:
- `screenshots/desktop.png` - clean desktop
- `screenshots/kitty.png` - terminal with a fetch command

Optimise the images (`oxipng`, `pngquant`, or ImageMagick) before committing.

</details>

## Stack

| Component | Choice | Dotfiles package |
|---|---|---|
| WM | [Hyprland](https://hypr.land/) | [`hypr`](hypr/.config/hypr) |
| Lock screen | DMS lock (`dms ipc call lock lock`) | `dux-shell` package (`/usr/bin/dms`) |
| Shell | Bash + Fish | [`bash`](bash), [`fish`](fish/.config/fish) |
| Terminal | [Kitty](https://sw.kovidgoyal.net/kitty/) | [`kitty`](kitty/.config/kitty) |
| Shell (bar, control center, OSD, notifications, launcher, settings) | Dux Modular Shell (`dux-shell` package) | `/usr/bin/dms` + `/usr/lib/systemd/user/dms.service` |
| DMS plugins | Quick Capture, face unlock (Howdy), internal keyboard toggle, VPN switch, prayer times | [`dms-plugins`](dms-plugins/.config/dms/plugins) |
| Editor | [Neovim](https://neovim.io/) (LazyVim) | [`nvim`](nvim/.config/nvim) |
| Prompt | [Starship](https://starship.rs/) | [`starship`](starship) |
| File manager | [Nautilus](https://apps.gnome.org/Nautilus/) (`$mod+e`, default `inode/directory`) | — |
| Gestures | [libinput-gestures](https://github.com/bulletmark/libinput-gestures) | [`libinput`](libinput/.config/libinput-gestures) |
| Music visualiser | [cava](https://github.com/karlstav/cava) | [`cava`](cava/.config/cava) |
| Browser | [Brave](https://brave.com/) | — |
| File picker / dialogs | [xdg-desktop-portal](https://github.com/flatpak/xdg-desktop-portal) (hyprland/gtk default, gnome FileChooser, gtk OpenURI) | [`xdg-portal`](xdg-portal/.config/xdg-desktop-portal) |
| Screenshots | `Print` = full, `$mod+Shift+S` = region (hover a window to snap, or drag) → Quick Capture annotator | DMS plugin |
| Recording | Quick Capture (DMS plugin) | `~/.config/dms/plugins/quickCapture` |
| System monitor | [btop](https://github.com/aristocratos/btop) | [`btop`](btop/.config/btop) |
| System info | [fastfetch](https://github.com/fastfetch-cli/fastfetch) | [`fastfetch`](fastfetch/.config/fastfetch) |
| GTK3 / GTK4 theming | DMS matugen (patched `adw-gtk3` copies for GTK3, `dank-colors.css` for GTK4) | [`gtk`](gtk/.config/gtk-3.0), [`gtk4`](gtk4/.config/gtk-4.0) |
| Git defaults | [git](https://git-scm.com/) | [`git`](git/.gitconfig) |
| Music daemon | [mpd](https://www.musicpd.org/) + [ncmpcpp](https://github.com/ncmpcpp/ncmpcpp) | [`mpd`](mpd/.config/mpd) |
| Helper scripts | PATH via `~/.scripts` | [`scripts`](scripts/.scripts) |

## Installation

```sh
git clone https://github.com/amir1330/dotfiles ~/dotfiles
cd ~/dotfiles
stow -t ~ agents bash btop cava control dms-plugins fastfetch fish git gtk gtk4 hypr kitty libinput mpd nvim opencode openspec scripts starship systemd themes xdg-portal
```

> You will need [GNU Stow](https://www.gnu.org/software/stow/) installed. After stowing, log out and back into Hyprland.
> `patches/`, `screenshots/` and `stylus/` are intentionally **not** stowed -- don't use bare `stow -t ~ */`.
> Firefox's Material Fox theme lives in the Firefox profile and is wired by DMS (`matugenBrowserProfiles`).

### Optional helper dependencies

- `howdy` for the face-unlock DMS plugin
- `sunshine` + `moonlight` for the streaming helpers
- `qutebrowser` and `nautilus` for the default browser/file-manager bindings

## Keybinds

`$mod` = <kbd>Super</kbd>/<kbd>Win</kbd>.

### General

| Bind | Action |
|---|---|
| `$mod+t` | open terminal (Kitty) |
| `$mod+q` | kill focused window |
| `$mod+d` | app launcher (dms) |
| `$mod+Shift+d` | spotlight bar (dms) |
| `$mod+b` | Qutebrowser |
| `$mod+e` | Nautilus file manager |
| `$mod+n` | DMS dash (overview) |
| `$mod+z` | control center (dms) |
| `$mod+v` | clipboard history (dms) |
| `$mod+Shift+w` | wallpaper & colors (dms) |
| `$mod+f` | toggle fullscreen |
| `$mod+Shift+f` | toggle floating |
| `$mod+space` | switch keyboard layout (`us` <-> `ru`) |
| `$mod+Shift+c` | reload Hyprland config |
| `$mod+Alt+l` | lock screen (DMS) |
| `$mod+/` | show keybind cheatsheet |
| `$mod+,` | DMS settings |
| `$mod+c` | hex dictation |
| `$mod+Shift+q` | `hyprshutdown` |
| `$mod+s` / `$mod+w` / `$mod+x` | pseudotile / group / split-toggle |
| `$mod+Tab` | next window in group |
| `$mod+Shift+r` / `$mod+Ctrl+r` | screen / region recording (Quick Capture) |
| `$mod+Shift+Mouse` / drag | resize / move floating window (right/left mouse) |

### Navigation

| Bind | Action |
|---|---|
| `$mod+h/j/k/l` | focus left/down/up/right |
| `$mod+arrows` | focus direction |
| `$mod+Shift+h/j/k/l` | move window |
| `$mod+Shift+arrows` | move window |
| `$mod+Ctrl+h/l` | previous/next workspace |

### Workspaces

| Bind | Action |
|---|---|
| `$mod+1` ... `$mod+0` | switch to workspace 1-10 |
| `$mod+Shift+1` ... `$mod+Shift+0` | move window to workspace 1-10 |

### Screenshots

| Key | Action |
|---|---|
| `Print` | full screen (Quick Capture) |
| `$mod+Shift+s` | region screenshot (Quick Capture) |

DMS Quick Capture uses its own annotator.

### Media & brightness

| Key | Action |
|---|---|
| `XF86AudioMute` / `XF86AudioLowerVolume` / `XF86AudioRaiseVolume` | volume control (2% steps) |
| `XF86AudioMicMute` | mic toggle |
| `XF86AudioPlay` / `XF86AudioNext` / `XF86AudioPrev` | media control |
| `XF86MonBrightnessDown` / `XF86MonBrightnessUp` | brightness (5% steps) |
| `$mod+Ctrl+minus` / `$mod+Ctrl+equal` | brightness, alternate (5% steps) |

### Touchpad

- 3/4-finger swipe left/right -> next/previous workspace.
- Right-mouse drag resizes the focused window; `$mod` + left-mouse drag moves it.

## Maintenance

Helper scripts live in [`scripts/.scripts`](scripts/.scripts) and are exposed on `PATH` via `~/.scripts`.

| Script | Purpose |
|---|---|
| `setup-health` | Audits broken symlinks, empty stow packages, uncommitted dotfiles changes, unmanaged `~/.config` entries, secrets in tracked files, and required tools. Prints `PASS`/`WARN`/`FAIL` per check and exits non-zero on any `FAIL`. |
| `setup-inventory` | Writes `~/setup-inventory.md` (override with `SETUP_INVENTORY_OUT`): OS/desktop, stow packages, toolchains, opencode providers, projects. |
| `setup-config-coverage` | Writes `~/.local/share/setup-config-coverage.md` classifying each `~/.config` entry as stow-managed, app-managed, or unmanaged (with adoption hints). |

The allowlist of app-managed config entries is curated in [`scripts/.scripts/setup-allowlist.sh`](scripts/.scripts/setup-allowlist.sh). Run `setup-health` after changing dotfiles to confirm the setup stays healthy.

Agent sessions read [`~/openspec/MEMORY.md`](openspec/openspec/MEMORY.md) at start (per [`~/AGENTS.md`](agents/AGENTS.md)) and append an entry when the session changed anything worth remembering. Plans still live in `~/openspec/changes/`.

## Scripts

| Script | What it does |
|---|---|
| [`control`](control/.config/control) (`ctl` backend) | System-state backend for the TUI settings app: `ctl <domain> status\|menu\|action` (wifi/bt/audio/brightness/theme/display/power/face). |
| `tuictl` (`~/projects/tuictl`, binary `~/.local/bin/tuictl`) | Standalone TUI control center built on OpenTUI (bun) over `ctl`. |
| `dms-app-colors-sync.py` / `dms-starship-sync.py` | Keep OpenCode, live kitty reload, Hyprland borders and starship in sync with the DMS/matugen palette (systemd path units + one run at login; no polling timer). |
| `firefox` / `firefox-auto` | Launch Firefox normally or with a WebDriver BiDi endpoint for agent control. |
| `lid-hypr.sh` + `lid-watch.service` | Lid close: lock, panel off, suspend after 180 s; lid open cancels suspend and restores output/keyboard wake. |
| `oc-usage` / `opencode-desktop-styled` | Show OpenCode Go allowance; launch the OpenCode desktop app with the DMS palette and square corners. |
| `stream-host` / `stream-display` / `stream-pc` | Moonlight/Sunshine helpers: toggle the laptop host, pick headless/mirror display, connect to the PC. |
| `vpn-mode` / `vpn-exclusive-watch` | Switch Hysteria2 and keep AmneziaWG (NetworkManager) and Hysteria2 mutually exclusive. |
| `internal-kbd` | Turn the laptop's internal AT keyboard on/off. |

## Theme

**DMS dynamic (matugen)** is the single source of truth. There is no separate `theme-apply` anymore.

- DMS reads the wallpaper, generates a Material You palette into `~/.cache/dms/dms-colors.json` and picks light/dark from it (`currentThemeName=dynamic`, `matugenScheme=scheme-tonal-spot`, `matugenSpec=dms`).
- On every change DMS writes GTK (patched `adw-gtk3` copies + GTK4 `dank-colors.css`), kitty (`dank-theme.conf`/`dank-tabs.conf`), Hyprland borders (`hypr/dms/colors.lua`), the Chromium policy, Firefox Material Fox CSS, and Cursor/Neovim templates; `dms-app-colors.path` triggers `dms-app-colors-sync.service` immediately (it also runs once at login) for OpenCode, live kitty reload, Hyprland borders and running-app state.
- `dms-starship-sync.path` triggers `dms-starship-sync.service` when `dms-colors.json` or `~/.config/starship.toml` changes (plus once at login); it regenerates `~/.cache/dms/starship.toml`, used by both bash and fish via `STARSHIP_CONFIG`.
- Change the theme from DMS (wallpaper picker / Appearance settings). The `ctl theme` domain and `tuictl` read the mode from `~/.cache/dms/dms-colors.json`.
- btop uses a static `dms-static.theme`; Brave/Rider keep their own app-level themes (DMS does not repaint them).

## Lock screen

DMS owns the lock screen (`dms ipc call lock lock`). `$mod+Alt+L` locks; suspend can be triggered from the DMS power menu or `systemctl suspend`.

---

<p align="center">
  <sub>Made with too much Material You.</sub>
</p>
