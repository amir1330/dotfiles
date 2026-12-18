#!/usr/bin/env python3
"""Keep apps in sync with the DMS/matugen palette.

- OpenCode palette, live kitty reload and Hyprland borders follow DMS.
"""
import glob
import hashlib
import json
import os
import subprocess
import sys

HOME = os.path.expanduser("~")
COLORS = os.path.join(HOME, ".cache/dms/dms-colors.json")
OPENCODE_CSS = os.path.join(HOME, ".config/ai.opencode.desktop/square.css")
STATE = os.path.join(HOME, ".cache/dms/app-colors-sync.hash")
HYPR_DIR = os.path.join("/run/user/1000/hypr")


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
    lines = ["/* DMS/matugen palette */",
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
        os.makedirs(os.path.dirname(OPENCODE_CSS), exist_ok=True)
        with open(OPENCODE_CSS, "w", encoding="utf-8") as f:
            f.write(css)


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


def reload_running_apps():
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
    try:
        with open(COLORS, "rb") as f:
            h.update(f.read())
    except OSError:
        pass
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

    sync_opencode(palette, dark)
    sync_hyprland(palette)
    if changed:
        reload_running_apps()
        os.makedirs(os.path.dirname(STATE), exist_ok=True)
        with open(STATE, "w", encoding="utf-8") as f:
            f.write(fp)
    return 0


if __name__ == "__main__":
    sys.exit(main())
