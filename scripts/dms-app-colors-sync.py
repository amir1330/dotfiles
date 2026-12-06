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
