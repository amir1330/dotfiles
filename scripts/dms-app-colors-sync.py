#!/usr/bin/env python3
"""Keep GTK and Firefox in sync with the DMS/matugen palette.

- GTK: neutral Adwaita base + DMS dank-colors.css, light/dark follows DMS mode.
- Firefox: generates plain CSS variables (no -moz-pref media gate) from
  ~/.cache/dms/dms-colors.json, imported by userChrome.css.
"""
import json
import os
import subprocess
import sys

HOME = os.path.expanduser("~")
COLORS = os.path.join(HOME, ".cache/dms/dms-colors.json")
FIREFOX_CSS = os.path.join(HOME, ".cache/dms/firefox-vars.css")
CURSOR_SETTINGS = os.path.join(HOME, ".config/Cursor/User/settings.json")
OPENCODE_CSS = os.path.join(HOME, ".config/ai.opencode.desktop/square.css")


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

    gset("gtk-theme", "Adwaita-dark" if dark else "Adwaita")
    gset("color-scheme", "prefer-dark" if dark else "default")

    sync_cursor(palette, dark)
    sync_opencode(palette, dark)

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
