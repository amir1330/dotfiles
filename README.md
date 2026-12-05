<h1 align="center">dotfiles</h1>

<p align="center">
  <b>A Gruvbox-flavoured Sway desktop on Arch, managed with GNU Stow.</b>
</p>

<p align="center">
  <a href="https://www.gnu.org/software/stow/"><img src="https://img.shields.io/badge/managed%20with-Stow-8ec07c?logo=gnu&logoColor=ebdbb2&style=for-the-badge&color=282828&labelColor=282828"></a>
  <a href="https://swaywm.org/"><img src="https://img.shields.io/badge/WM-Sway-458588?style=for-the-badge&color=282828&labelColor=282828"></a>
  <a href="https://github.com/morhetz/gruvbox"><img src="https://img.shields.io/badge/theme-Gruvbox-d79921?style=for-the-badge&color=282828&labelColor=282828"></a>
  <a href="https://archlinux.org/"><img src="https://img.shields.io/badge/OS-Arch-1793d1?style=for-the-badge&color=282828&labelColor=282828&logo=arch-linux&logoColor=1793d1"></a>
</p>

<p align="center">
  <img src="screenshots/desktop.png" alt="Desktop screenshot" width="85%">
</p>

> **NOTE: Screenshots are placeholders.** See the <a href="#screenshots">Screenshots</a> section for capture instructions.

## Features

| Feature | Description |
|---|---|
| **Tiling WM** | Sway with smart gaps, pixel borders, and touchpad gestures. |
| **Theme engine** | One canonical Gruvbox palette (morhetz, dark + light) for everything. `theme-apply dark\|light` re-renders every app config from `~/.config/theme/palette.json`; GTK uses a patched exact-Gruvbox Colloid build. |
| **Keyboard-driven** | Vim-style navigation, workspace switching, and a full screenshot/media keybind set. |
| **Helper scripts** | Wallpaper picker, workspace navigator, network frontend, screenshot tools, prayer times, and more. |
| **Self-auditing** | `setup-health`, `setup-inventory`, and `setup-config-coverage` keep the install honest. |
| **Lock-safe** | `swaylock` is wrapped so it always opens with the `us` keyboard layout, even if you locked while typing in `ru`. |

## Screenshots

<p align="center">
  <img src="screenshots/rh-shell-light.png" alt="rh-shell: bar + control shade" width="80%">
</p>

<p align="center">
  <img src="screenshots/kitty.png" alt="Kitty terminal" width="45%">
</p>

<details>
<summary>How to capture these screenshots</summary>

Run the helper script on your live Sway session:

```sh
~/.config/sway/scripts/capture-readme-screenshots.sh
```

It will write:
- `screenshots/desktop.png` - clean desktop
- `screenshots/kitty.png` - terminal with a fetch command

Optimise the images (`oxipng`, `pngquant`, or ImageMagick) before committing.

</details>

## Stack

| Component | Choice | Dotfiles package |
|---|---|---|
| WM | [Sway](https://swaywm.org/) | [`sway`](sway/.config/sway) |
| Lock screen | [Swaylock](https://github.com/swaywm/swaylock) | [`swaylock`](swaylock/.config/swaylock) |
| Shell | Bash + Fish | [`bash`](bash), [`fish`](fish/.config/fish) |
| Terminal | [Kitty](https://sw.kovidgoyal.net/kitty/) | [`kitty`](kitty/.config/kitty) |
| Shell (bar, shade, OSD, notifications, clipboard, pickers) | [rh-shell](https://github.com/amir1330/rh-shell) (Rust + iced) | `~/projects/rh-shell` |
| Editor | [Neovim](https://neovim.io/) (LazyVim) | [`nvim`](nvim/.config/nvim) |
| Prompt | [Starship](https://starship.rs/) | [`starship`](starship) |
| File manager | [Nautilus](https://apps.gnome.org/Nautilus/) (warmed windowless at login, `$mod+e`) | [`sway`](sway/.config/sway) (`nautilus-preload.sh`) |
| Gestures | [libinput-gestures](https://github.com/bulletmark/libinput-gestures) | [`libinput`](libinput/.config/libinput-gestures) |
| Music visualiser | [cava](https://github.com/karlstav/cava) | [`cava`](cava/.config/cava) |
| Browser (+ Gruvbox theme) | [Brave](https://brave.com/) | [`brave`](brave/.config/brave-gruvbox) + [`scripts`](scripts/.scripts) (`brave`, `brave-gruvbox-launch`, `brave-gruvbox-switch`) |
| File picker / dialogs | [xdg-desktop-portal](https://github.com/flatpak/xdg-desktop-portal) (gtk/wlr backends) | [`xdg-portal`](xdg-portal/.config/xdg-desktop-portal) |
| Screenshots (annotate) | [swappy](https://github.com/jtheoof/swappy) | [`swappy`](swappy/.config/swappy) |
| System monitor | [btop](https://github.com/aristocratos/btop) | [`btop`](btop/.config/btop) |
| System info | [fastfetch](https://github.com/fastfetch-cli/fastfetch) | [`fastfetch`](fastfetch/.config/fastfetch) |
| GTK3 / GTK4 + Qt theming | Gruvbox-Dark/Light | [`gtk`](gtk/.config/gtk-3.0), [`gtk4`](gtk4/.config/gtk-4.0), [`qt`](qt/.config) |
| Git defaults | [git](https://git-scm.com/) | [`git`](git/.gitconfig) |
| Music daemon | [mpd](https://www.musicpd.org/) + [ncmpcpp](https://github.com/ncmpcpp/ncmpcpp) | [`mpd`](mpd/.config/mpd) |
| File manager (alt) | pickfm (custom GtkFileChooser-based manager) | [`pickfm`](pickfm/.local/share/applications) |
| Helper scripts | PATH via `~/.scripts` | [`scripts`](scripts/.scripts) |

## Installation

```sh
git clone https://github.com/amir1330/dotfiles ~/dotfiles
cd ~/dotfiles
stow -t ~ bash fish git starship scripts theme sway kitty swaylock btop cava fastfetch gtk gtk4 qt mpd swappy xdg-portal libinput brave nvim opencode openspec pickfm agents control
```

> You will need [GNU Stow](https://www.gnu.org/software/stow/) installed. After stowing, log out and back into Sway.
> `screenshots/` (placeholder images) and `ags/` (unused Hyprland panel) are intentionally **not** stowed -- don't use bare `stow -t ~ */`.

### Dependencies

The region OCR keybinding (`$mod+Ctrl+s`) needs Tesseract with English and Russian language data:

```sh
sudo pacman -S tesseract tesseract-data-eng tesseract-data-rus
```

## Keybinds

`$mod` = <kbd>Super</kbd>/<kbd>Win</kbd>.

### General

| Bind | Action |
|---|---|
| `$mod+t` | open terminal (Kitty) |
| `$mod+q` | kill focused window |
| `$mod+d` | rh-shell app picker |
| `$mod+Shift+d` | rh-shell run dialog |
| `$mod+b` | Qutebrowser |
| `$mod+e` | Nautilus file manager |
| `$mod+z` | power / session shade |
| `$mod+v` | rh-shell clipboard history |
| `$mod+Shift+w` | wallpaper picker (with theme switch) |
| `$mod+f` | toggle fullscreen |
| `$mod+Shift+f` | toggle floating |
| `$mod+a` | focus parent container |
| `$mod+space` | switch keyboard layout (`us` <-> `ru`) |
| `$mod+minus` / `$mod+Shift+minus` | scratchpad show / move |
| `$mod+Shift+c` | reload Sway config |
| `$mod+/` | show keybind cheatsheet |
| `$mod+,` | TUI control center (`tuictl`: wifi/bt/audio/theme/power) |
| `$mod+Shift+q` | exit Sway (with confirmation) |
| `$mod+s` / `$mod+w` / `$mod+x` | stacking / tabbed / split-toggle layout |
| `$mod+r` | enter resize mode |
| `$mod+Shift+r` | screen recording (desktop audio) |
| `$mod+Ctrl+r` | screen recording (mic + desktop audio) |
| `$mod+Ctrl+Shift+n` / `$mod+Ctrl+Alt+n` | night light on / off (`wlsunset`) |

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
| `Print` | full screen |
| `$mod+Shift+s` | active window |
| `$mod+Ctrl+s` | OCR selected region (copy text to clipboard) |

The annotation window temporarily switches the keyboard layout to `us` so swappy's English shortcuts (`a`, `t`, `q`, etc.) work even if you were typing in `ru`. OCR uses Tesseract with English + Russian language data.

### Media & brightness

| Key | Action |
|---|---|
| `XF86AudioMute` / `XF86AudioLowerVolume` / `XF86AudioRaiseVolume` | volume control (2% steps, no key repeat) |
| `XF86AudioMicMute` | mic toggle |
| `XF86AudioPlay` / `XF86AudioNext` / `XF86AudioPrev` | media control |
| `XF86MonBrightnessDown` / `XF86MonBrightnessUp` | brightness (2% steps, no key repeat) |
| `$mod+Ctrl+minus` / `$mod+Ctrl+equal` | brightness, alternate (2% steps, no key repeat) |

### Touchpad

- 3-finger swipe left/right -> next/previous workspace.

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
| [`sway/scripts/lock.sh`](sway/.config/sway/scripts/lock.sh) | Switches keyboard layout to `us`, then runs `swaylock`. Called from the Wlogout lock and suspend buttons. |
| [`control`](control/.config/control) (`ctl` backend) | System-state backend for the TUI settings app: `ctl <domain> status\|menu\|action` (wifi/bt/audio/brightness/theme/display/nightlight/input/power/face). |
| `tuictl` (`~/projects/tuictl`, бинарь `~/.local/bin/tuictl`) | Own TUI control center on OpenTUI (bun): hub + 10 экранов поверх `ctl`, `$mod+,`. |
| `rh-shell wall` | Wallpaper picker; picks dark/light from the image brightness and calls `theme-apply`. |
| `theme-render` / `theme-apply` / `theme-check` | Render the canonical palette into `~/.local/state/gruvbox/{dark,light}`, switch the whole desktop (`dark`, `light`, `toggle`), and verify that no config uses a colour outside the palette. |
| [`gtk-theme/build-colloid.sh`](gtk-theme/build-colloid.sh) | Builds `~/.themes/Colloid-Yellow-{Dark,Light}-Gruvbox` from Colloid with the palette patched to exact morhetz Gruvbox (no sudo needed). |
| [`sway/scripts/workspace-nav.sh`](sway/.config/sway/scripts/workspace-nav.sh) | Smart workspace navigation. |
| [`sway/scripts/screenrecord.sh`](sway/.config/sway/scripts/screenrecord.sh) | Screen recording (desktop audio). |
| [`sway/scripts/screenrecord-mic.sh`](sway/.config/sway/scripts/screenrecord-mic.sh) | Screen recording with mic + desktop audio. |
| [`sway/.config/sway/screenshot.sh`](sway/.config/sway/screenshot.sh) | Screen/window/region/freeze screenshots. |
| [`sway/scripts/ocr.sh`](sway/.config/sway/scripts/ocr.sh) | OCR a selected screen region with Tesseract and copy the text to the clipboard (`$mod+Ctrl+s`). |
| [`sway/scripts/nautilus-preload.sh`](sway/.config/sway/scripts/nautilus-preload.sh) | Warms Nautilus at login with no window (`--gapplication-service`) so `$mod+e` opens instantly. |
| `~/.config/rh-shell/scripts/backlight.sh` | Steps the internal panel brightness by 2%; called from the brightness keys. The OSD follows the sysfs value. |
| [`scripts/brave`](scripts/.scripts/brave), [`brave-gruvbox-launch`](scripts/.scripts/brave-gruvbox-launch), [`brave-gruvbox-switch`](scripts/.scripts/brave-gruvbox-switch) | Brave Gruvbox theme/NTP sync with the system theme (dark/light from `~/.cache/current-theme`). |
| [`brave manifests`](brave/.config/brave-gruvbox) | Fallback theme manifests; the live manifest is rendered into `~/.local/state/gruvbox/current/brave-theme/` and copied by `brave-gruvbox-switch`. |

## Theme

One palette for the whole desktop: **morhetz Gruvbox**, dark and light, no Material/Contrast variants.

- Source of truth: [`theme/.config/theme/palette.json`](theme/.config/theme/palette.json) (roles: base/chrome/raised/surface/border/fg/accent/semantic colours).
- `theme-render` writes every app artefact to `~/.local/state/gruvbox/{dark,light}`; configs import or symlink through `~/.local/state/gruvbox/current`, so switching never rewrites tracked dotfiles.
- `theme-apply dark|light|toggle` flips the state, reloads Waybar/SwayNC/Sway, live-repaints Kitty, updates GTK/Qt/icons, and notifies about apps that need a restart (browsers, Rider).
- `$mod+Shift+w` (wallpaper picker) and the TUI control center both call `theme-apply`; the theme follows the wallpaper brightness.
- GTK3/GTK4: `~/.themes/Colloid-Yellow-Dark-Gruvbox` / `Colloid-Yellow-Light-Gruvbox`, built by [`gtk-theme/build-colloid.sh`](gtk-theme/build-colloid.sh) with the exact palette. libadwaita named colours are rendered from the same tokens.
- Qt: generated `qt5ct`/`qt6ct` dark and light colour schemes; Kvantum/Catppuccin leftovers are no longer referenced.
- `theme-check` audits every rendered file (and the configs that still carry literals) against the palette; it must print `all colours are canonical Gruvbox`.
- First install: `stow -t ~ theme` then `~/.scripts/theme-apply dark`.

## Lock screen layout fix

Because Sway uses both `us` and `ru` keyboard layouts, locking with `swaylock` while the active layout is `ru` makes it impossible to type an English password. The [`lock.sh`](sway/.config/sway/scripts/lock.sh) wrapper switches the keyboard layout to `us` before launching `swaylock`, so the lock screen is always usable. The Wlogout `lock` and `suspend` actions both use this wrapper.

---

<p align="center">
  <sub>Made with too much Gruvbox.</sub>
</p>
