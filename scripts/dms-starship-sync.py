#!/usr/bin/env python3
"""Regenerate a starship config whose palette follows DMS/matugen colours.

Reads ~/.cache/dms/dms-colors.json (written by DMS on every theme change) and
rewrites the palette + per-segment foregrounds of the base starship.toml into
~/.cache/dms/starship.toml.
"""
import json
import os
import re
import sys

HOME = os.path.expanduser("~")
COLORS = os.path.join(HOME, ".cache/dms/dms-colors.json")
BASE = os.path.join(HOME, ".config/starship.toml")
OUT = os.path.join(HOME, ".cache/dms/starship.toml")

def load():
    with open(COLORS, encoding="utf-8") as f:
        data = json.load(f)
    mode = data.get("mode") or "dark"
    palette = (data.get("colors") or {}).get(mode) or {}
    return palette

def gen(palette):
    c = lambda k, d="#000000": palette.get(k, d)
    values = {
        "color_orange": c("primary"),
        "color_on_orange": c("on_primary"),
        "color_yellow": c("secondary"),
        "color_on_yellow": c("on_secondary"),
        "color_aqua": c("tertiary"),
        "color_on_aqua": c("on_tertiary"),
        "color_blue": c("primary_container"),
        "color_on_blue": c("on_primary_container"),
        "color_bg3": c("surface_container_highest", c("surface_container_high")),
        "color_on_bg3": c("on_surface"),
        "color_bg1": c("surface_container"),
        "color_on_bg1": c("on_surface"),
        "color_fg0": c("on_surface"),
        "color_green": c("tertiary"),
        "color_red": c("error"),
        "color_purple": c("tertiary_container"),
    }
    # backgrounds referenced with the generic fg get their matching "on" colour
    for bg in ("color_orange", "color_yellow", "color_aqua", "color_blue", "color_bg3", "color_bg1"):
        values.setdefault("color_on_" + bg.split("color_", 1)[1], values["color_fg0"])
    return values

def main():
    palette = load()
    try:
        with open(BASE, encoding="utf-8") as f:
            base = f.read()
    except FileNotFoundError:
        print("base starship.toml missing", file=sys.stderr)
        return 1
    values = gen(palette)

    block = "[palettes.dms]\n" + "\n".join(f"{k} = '{v}'" for k, v in values.items()) + "\n"
    base = re.sub(r"\[palettes\.gruvbox_dark\][^\[]*", block, base, count=1)
    base = base.replace("palette = 'gruvbox_dark'", "palette = 'dms'")

    # readable text on every coloured segment
    for bg in ("color_orange", "color_yellow", "color_aqua", "color_blue", "color_bg3", "color_bg1"):
        on = f"color_on_{bg[6:]}"
        base = base.replace(f"fg:color_fg0 bg:{bg}", f"fg:{on} bg:{bg}")
        base = base.replace(f"bg:{bg} fg:color_fg0", f"bg:{bg} fg:{on}")

    os.makedirs(os.path.dirname(OUT), exist_ok=True)
    if os.path.exists(OUT):
        with open(OUT, encoding="utf-8") as f:
            if f.read() == base:
                return 0
    tmp = OUT + ".tmp"
    with open(tmp, "w", encoding="utf-8") as f:
        f.write(base)
    os.replace(tmp, OUT)
    print("starship palette ->", OUT)
    return 0

if __name__ == "__main__":
    sys.exit(main())
