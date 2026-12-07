#!/usr/bin/env python3
"""Keep GTK and Firefox in sync with the DMS/matugen palette.

- GTK: neutral Adwaita base + DMS dank-colors.css, light/dark follows DMS mode.
- Firefox: generates plain CSS variables (no -moz-pref media gate) from
  ~/.cache/dms/dms-colors.json, imported by userChrome.css.
"""
import glob
import hashlib
import json
import os
import subprocess
import sys
import time

HOME = os.path.expanduser("~")
COLORS = os.path.join(HOME, ".cache/dms/dms-colors.json")
FIREFOX_CSS = os.path.join(HOME, ".cache/dms/firefox-vars.css")
CURSOR_SETTINGS = os.path.join(HOME, ".config/Cursor/User/settings.json")
OPENCODE_CSS = os.path.join(HOME, ".config/ai.opencode.desktop/square.css")
STATE = os.path.join(HOME, ".cache/dms/app-colors-sync.hash")
GTK_CSS = os.path.join(HOME, ".config/gtk-3.0/dank-colors.css")
GTK3_PALETTE = os.path.join(HOME, ".config/gtk-3.0/dms-palette.css")
NVIM_COLORS = os.path.join(HOME, ".config/nvim/colors/dms.lua")
NVIM_LUALINE = os.path.join(HOME, ".config/nvim/lua/lualine/themes/dms.lua")
NVIM_TEMPLATE = os.path.join(HOME, ".local/share/dms/dms/matugen/templates/neovim-colors.lua")
HYPR_DIR = os.path.join("/run/user/1000/hypr")


def gset(key, value):
    try:
        cur = subprocess.check_output(
            ["gsettings", "get", "org.gnome.desktop.interface", key],
            text=True, stderr=subprocess.DEVNULL,
        ).strip()
    except Exception:
        cur = ""
    want = "'%s'" % value
    if cur != want:
        subprocess.run(
            ["gsettings", "set", "org.gnome.desktop.interface", key, value],
            check=False, stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL,
        )


def sync_opencode(palette, dark):
    if not palette:
        return
    c = lambda k, d="#000000": palette.get(k, d)
    variables = {
        "--background-base": c("surface"),
        "--background-stronger": c("surface_container_low"),
        "--color-background-base": c("surface"),
        "--color-v2-background-bg-base": c("surface"),
        "--border-base": c("outline_variant"),
        "--border-weak-base": c("outline_variant"),
        "--border-weaker-base": c("outline_variant"),
        "--border-strong-base": c("outline"),
        "--color-border-weak-base": c("outline_variant"),
        "--color-v2-border-border-base": c("outline_variant"),
        "--border-interactive-base": c("primary"),
        "--border-critical-base": c("error"),
        "--input-base": c("surface_container_high"),
        "--color-surface-base": c("surface_container_low"),
        "--color-surface-raised-base": c("surface_container"),
        "--text-base": c("on_surface"),
        "--color-text-base": c("on_surface"),
        "--text-strong-base": c("on_surface"),
        "--text-weaker-base": c("on_surface_variant"),
        "--text-weak-base": c("on_surface_variant"),
        "--color-text-interactive-base": c("primary"),
        "--text-interactive-base": c("primary"),
        "--icon-base": c("on_surface"),
        "--color-icon-base": c("on_surface"),
        "--icon-strong-base": c("on_surface"),
        "--icon-weak-base": c("on_surface_variant"),
        "--icon-interactive-base": c("primary"),
        "--color-v2-text-text-base": c("on_surface"),
        "--color-v2-icon-icon-base": c("on_surface"),
        "--button-primary-base": c("primary"),
        "--button-secondary-base": c("surface_container_high"),
        "--diffs-addition-base": c("tertiary"),
        "--diffs-deletion-base": c("error"),
        "--diffs-modified-base": c("secondary"),
        # OpenCode desktop v2 design tokens
        "--v2-background-bg-base": c("surface"),
        "--v2-background-bg-deep": c("surface_container_lowest" if dark else "surface_container_low"),
        "--v2-background-bg-contrast": c("inverse_surface"),
        "--v2-background-bg-accent": c("primary"),
        "--v2-background-bg-button-neutral": c("surface_container_high"),
        "--v2-background-bg-layer-01": c("surface_container_low"),
        "--v2-background-bg-layer-02": c("surface_container"),
        "--v2-background-bg-layer-03": c("surface_container_high"),
        "--v2-text-text-base": c("on_surface"),
        "--v2-text-text-muted": c("on_surface_variant"),
        "--v2-text-text-faint": c("outline"),
        "--v2-text-text-accent": c("primary"),
        "--v2-border-border-base": c("outline_variant"),
        "--v2-border-border-muted": c("outline_variant"),
        "--v2-border-border-strong": c("outline"),
        "--v2-border-border-focus": c("primary"),
        "--v2-icon-icon-base": c("on_surface"),
        "--v2-icon-icon-muted": c("on_surface_variant"),
        "--v2-icon-icon-faint": c("outline"),
        "--v2-icon-icon-accent": c("primary"),
        "--v2-state-fg-danger": c("error"),
        "--v2-state-fg-success": c("tertiary"),
    }
    lines = ["/* square everything in the OpenCode desktop UI */",
             "*, *::before, *::after {", "  border-radius: 0 !important;", "}",
             "", "/* DMS/matugen palette */",
             "html:root, body {"]
    for key, value in variables.items():
        lines.append("  %s: %s !important;" % (key, value))
    lines.append("}")
    lines.append("html, body { background: %s !important; color: %s !important; }" % (c("surface"), c("on_surface")))
    lines.append("")
    css = "\n".join(lines)
    try:
        old = open(OPENCODE_CSS, encoding="utf-8").read()
    except OSError:
        old = ""
    if old != css:
        with open(OPENCODE_CSS, "w", encoding="utf-8") as f:
            f.write(css)


def sync_pywalfox(palette, mode, dark):
    if not palette:
        return
    c = lambda k, d="#000000": palette.get(k, d)
    wallpaper = ""
    try:
        with open(os.path.join(HOME, ".local/state/dms/session.json"), encoding="utf-8") as f:
            wallpaper = json.load(f).get("wallpaperPath") or ""
    except Exception:
        pass
    data = {
        "wallpaper": wallpaper,
        "alpha": "100",
        "special": {
            "background": c("surface"),
            "foreground": c("on_surface"),
            "cursor": c("primary"),
        },
        "colors": {
            # Pywalfox uses different palette indices per template: the light
            # template takes text from color0 and derives the background from
            # color7, so color0 must stay dark in light mode.
            "color0": c("on_surface") if not dark else c("background"),
            "color1": c("surface_container_highest"),
            "color2": c("surface_container_lowest"),
            "color3": c("primary"),
            "color4": c("tertiary"),
            "color5": c("secondary"),
            "color6": c("on_tertiary"),
            "color7": "#c8c2ba" if not dark else c("surface_dim"),
            "color8": c("on_secondary"),
            "color9": c("error_container"),
            "color10": c("primary"),
            "color11": c("on_error_container"),
            "color12": c("on_primary"),
            "color13": c("secondary"),
            "color14": c("inverse_primary"),
            "color15": c("on_surface"),
        },
    }
    path = os.path.join(HOME, ".cache/wal/colors.json")
    text = json.dumps(data, indent=2) + "\n"
    try:
        old = open(path, encoding="utf-8").read()
    except OSError:
        old = ""
    if old != text:
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w", encoding="utf-8") as f:
            f.write(text)
        subprocess.run(["pywalfox", "dark" if dark else "light"], check=False,
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
        subprocess.run(["pywalfox", "update"], check=False,
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def write_if_changed(path, text):
    try:
        old = open(path, encoding="utf-8").read()
    except OSError:
        old = ""
    if old != text:
        os.makedirs(os.path.dirname(path), exist_ok=True)
        with open(path, "w", encoding="utf-8") as f:
            f.write(text)


def sync_neovim(palette):
    """DMS' matugen worker skips the nvim template; render it from the palette."""
    if not palette:
        return
    try:
        template = open(NVIM_TEMPLATE, encoding="utf-8").read()
    except OSError:
        return
    text = template.replace("{{colors.source_color.default.hex}}", palette.get("source_color", "#000000"))
    text = text.replace("{{colors.background.default.hex}}", palette.get("background", "#000000"))
    write_if_changed(NVIM_COLORS, text)
    write_if_changed(
        NVIM_LUALINE,
        "-- generated by dms-app-colors-sync\n"
        'return require("lualine.themes._base46")("dms")\n',
    )


def sync_gtk3(palette):
    """GTK3 widgets use the classic theme_* colour roles, not libadwaita's."""
    if not palette:
        return
    c = lambda k, d="#000000": palette.get(k, d)
    roles = {
        "theme_bg_color": c("surface_container"),
        "theme_fg_color": c("on_surface"),
        "theme_base_color": c("surface_container_low"),
        "theme_text_color": c("on_surface"),
        "theme_selected_bg_color": c("primary"),
        "theme_selected_fg_color": c("on_primary"),
        "insensitive_bg_color": c("surface_container_high"),
        "insensitive_fg_color": c("on_surface_variant"),
        "insensitive_base_color": c("surface_container"),
        "theme_unfocused_bg_color": c("surface"),
        "theme_unfocused_fg_color": c("on_surface"),
        "theme_unfocused_base_color": c("surface_container_low"),
        "theme_unfocused_text_color": c("on_surface"),
        "theme_unfocused_selected_bg_color": c("primary"),
        "theme_unfocused_selected_fg_color": c("on_primary"),
        "borders": c("outline_variant"),
        "solid_borders": c("outline"),
        "content_view_bg": c("surface_container_low"),
        "link_color": c("primary"),
        "error_color": c("error"),
        "warning_color": c("secondary"),
        "success_color": c("tertiary"),
    }
    lines = ["/* DMS palette for GTK3 widgets (generated; do not edit) */"]
    for key, value in roles.items():
        lines.append("@define-color %s %s;" % (key, value))
    lines.append("")
    text = "\n".join(lines)
    try:
        old = open(GTK3_PALETTE, encoding="utf-8").read()
    except OSError:
        old = ""
    if old != text:
        with open(GTK3_PALETTE, "w", encoding="utf-8") as f:
            f.write(text)


def sync_cursor(palette, dark):
    if not palette or not os.path.exists(CURSOR_SETTINGS):
        return
    c = lambda k, d="#000000": palette.get(k, d)
    colors = {
        "editor.background": c("surface"),
        "editor.foreground": c("on_surface"),
        "editorCursor.foreground": c("primary"),
        "editor.selectionBackground": c("primary_container"),
        "editorLineNumber.foreground": c("outline"),
        "editorLineNumber.activeForeground": c("on_surface"),
        "sideBar.background": c("surface_container_low"),
        "sideBar.foreground": c("on_surface"),
        "sideBar.border": c("outline_variant"),
        "activityBar.background": c("surface_container"),
        "activityBar.foreground": c("on_surface"),
        "activityBar.border": c("outline_variant"),
        "activityBarBadge.background": c("primary"),
        "activityBarBadge.foreground": c("on_primary"),
        "statusBar.background": c("surface_container"),
        "statusBar.foreground": c("on_surface"),
        "statusBar.border": c("outline_variant"),
        "titleBar.activeBackground": c("surface_container_low"),
        "titleBar.activeForeground": c("on_surface"),
        "titleBar.inactiveBackground": c("surface_container_low"),
        "titleBar.inactiveForeground": c("on_surface_variant"),
        "titleBar.border": c("outline_variant"),
        "editorGroupHeader.tabsBackground": c("surface_container_low"),
        "editorGroupHeader.tabsBorder": c("outline_variant"),
        "tab.activeBackground": c("surface"),
        "tab.activeForeground": c("on_surface"),
        "tab.inactiveBackground": c("surface_container_low"),
        "tab.inactiveForeground": c("on_surface_variant"),
        "tab.border": c("outline_variant"),
        "panel.background": c("surface_container_low"),
        "panel.foreground": c("on_surface"),
        "panel.border": c("outline_variant"),
        "input.background": c("surface_container_high"),
        "input.foreground": c("on_surface"),
        "input.border": c("outline"),
        "dropdown.background": c("surface_container_high"),
        "dropdown.foreground": c("on_surface"),
        "dropdown.border": c("outline"),
        "button.background": c("primary"),
        "button.foreground": c("on_primary"),
        "button.hoverBackground": c("primary_container"),
        "badge.background": c("primary"),
        "badge.foreground": c("on_primary"),
        "list.activeSelectionBackground": c("primary_container"),
        "list.activeSelectionForeground": c("on_primary_container"),
        "list.inactiveSelectionBackground": c("surface_container_high"),
        "list.hoverBackground": c("surface_container_high"),
        "focusBorder": c("primary"),
        "menu.background": c("surface_container"),
        "menu.foreground": c("on_surface"),
        "quickInput.background": c("surface_container"),
        "quickInput.foreground": c("on_surface"),
        "terminal.background": c("surface"),
        "terminal.foreground": c("on_surface"),
        "terminalCursor.foreground": c("primary"),
        "editorWidget.background": c("surface_container"),
        "editorWidget.border": c("outline_variant"),
        "editorHoverWidget.background": c("surface_container"),
        "notifications.background": c("surface_container"),
        "notifications.foreground": c("on_surface"),
    }
    try:
        with open(CURSOR_SETTINGS, encoding="utf-8") as f:
            data = json.load(f)
    except Exception:
        return
    data["workbench.colorTheme"] = "Default Dark Modern" if dark else "Default Light Modern"
    data["workbench.preferredDarkColorTheme"] = "Default Dark Modern"
    data["workbench.preferredLightColorTheme"] = "Default Light Modern"
    data["window.autoDetectColorScheme"] = True
    data["workbench.colorCustomizations"] = colors
    text = json.dumps(data, indent=2, ensure_ascii=False) + "\n"
    try:
        old = open(CURSOR_SETTINGS, encoding="utf-8").read()
    except OSError:
        old = ""
    if old != text:
        with open(CURSOR_SETTINGS, "w", encoding="utf-8") as f:
            f.write(text)


def hypr_env():
    env = dict(os.environ)
    if not env.get("HYPRLAND_INSTANCE_SIGNATURE"):
        try:
            sigs = sorted(os.listdir(HYPR_DIR))
            if sigs:
                env["HYPRLAND_INSTANCE_SIGNATURE"] = sigs[0]
        except OSError:
            pass
    env.setdefault("XDG_RUNTIME_DIR", "/run/user/1000")
    return env


def hyprctl(*args):
    try:
        subprocess.run(["hyprctl", *args], env=hypr_env(), check=False,
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    except Exception:
        pass


def sync_hyprland(palette):
    if not palette:
        return
    active = (palette.get("primary") or "79590c").lstrip("#")
    inactive = (palette.get("outline") or "7f7667").lstrip("#")
    expr = ('hl.config({ general = { col = { active_border = { colors = { "rgba(%sff)" } }, '
            'inactive_border = "rgba(%sff)" } } })') % (active, inactive)
    hyprctl("eval", expr)


def reload_running_apps(dark):
    # Running GTK apps only reload their user CSS on a theme change.
    alt = "Adwaita" if dark else "Adwaita-dark"
    want = "Adwaita-dark" if dark else "Adwaita"
    gset("gtk-theme", alt)
    time.sleep(0.12)
    gset("gtk-theme", want)
    # libadwaita (GTK4) only re-reads the user CSS when the colour scheme
    # changes; flip away and back within DMS's 750 ms portal settle window.
    target = "prefer-dark" if dark else "default"
    other = "default" if dark else "prefer-dark"
    gset("color-scheme", other)
    time.sleep(0.05)
    gset("color-scheme", target)
    # kitty: push the new palette into every running instance immediately
    kitty_colors = os.path.join(HOME, ".config/kitty/dank-theme.conf")
    for sock in glob.glob("/tmp/kitty-*"):
        subprocess.run(["kitty", "@", "--to", "unix:" + sock, "set-colors",
                        "--all", "--configured", kitty_colors], check=False,
                       stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)
    # fallback for older kitty / no remote control
    subprocess.run(["pkill", "-USR1", "-x", "kitty"], check=False,
                   stdout=subprocess.DEVNULL, stderr=subprocess.DEVNULL)


def fingerprint():
    h = hashlib.sha256()
    for path in (COLORS, GTK_CSS):
        try:
            with open(path, "rb") as f:
                h.update(f.read())
        except OSError:
            h.update(b"")
    return h.hexdigest()


def main():
    try:
        with open(COLORS, encoding="utf-8") as f:
            data = json.load(f)
    except Exception as e:
        print("no dms colors:", e, file=sys.stderr)
        return 1

    mode = data.get("mode") or "light"
    palette = (data.get("colors") or {}).get(mode) or {}
    dark = mode == "dark"

    fp = fingerprint()
    try:
        old_fp = open(STATE, encoding="utf-8").read().strip()
    except OSError:
        old_fp = ""
    changed = fp != old_fp

    gset("gtk-theme", "Adwaita-dark" if dark else "Adwaita")
    gset("color-scheme", "prefer-dark" if dark else "default")

    sync_neovim(palette)
    sync_gtk3(palette)
    sync_cursor(palette, dark)
    sync_opencode(palette, dark)
    sync_hyprland(palette)
    sync_pywalfox(palette, mode, dark)
    if changed:
        reload_running_apps(dark)
        os.makedirs(os.path.dirname(STATE), exist_ok=True)
        with open(STATE, "w", encoding="utf-8") as f:
            f.write(fp)

    if palette:
        lines = [":root {"]
        for key, value in palette.items():
            lines.append("  --md-sys-color-%s: %s;" % (key.replace("_", "-"), value))
        lines.append("  color-scheme: %s;" % ("dark" if dark else "light"))
        lines.append("}")
        css = "\n".join(lines) + "\n"
        os.makedirs(os.path.dirname(FIREFOX_CSS), exist_ok=True)
        try:
            old = open(FIREFOX_CSS, encoding="utf-8").read()
        except OSError:
            old = ""
        if old != css:
            with open(FIREFOX_CSS, "w", encoding="utf-8") as f:
                f.write(css)
    return 0


if __name__ == "__main__":
    sys.exit(main())
