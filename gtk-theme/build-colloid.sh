#!/usr/bin/env bash
# Build the exact-Gruvbox GTK theme (Colloid, patched to the morhetz palette).
#
#   ./build-colloid.sh
#
# Produces ~/.themes/Colloid-Yellow-{Dark,Light}-Gruvbox from upstream
# vinceliuice/Colloid-gtk-theme. Needs either `sassc` or node/npm (the script
# creates a local sassc shim around `npx sass`, so no sudo is required).
set -euo pipefail

SRC="${COLLOID_SRC:-$HOME/.cache/colloid-gtk-theme}"
DEST="${COLLOID_DEST:-$HOME/.themes}"

if [[ ! -d "$SRC/.git" ]]; then
  mkdir -p "$(dirname "$SRC")"
  git clone --depth 1 https://github.com/vinceliuice/Colloid-gtk-theme.git "$SRC"
fi

python3 - "$SRC" <<'PATCH'
import re
import sys
from pathlib import Path

src = Path(sys.argv[1])

# 1) exact morhetz palette + canonical dark ladder
p = src / "src/sass/_color-palette-gruvbox.scss"
t = p.read_text()
for old, new in {
    "$purple-light: #d386cd;": "$purple-light: #d3869b;",
    "$purple-dark: #ab62b1;": "$purple-dark: #b16286;",
    "$grey-250: #ccbeb8;": "$grey-250: #d5c4a1;",
    "$grey-450: #868686;": "$grey-450: #7c6f64;",
    "$grey-700: #282524;": "$grey-700: #282828;",
    "$grey-750: #242220;": "$grey-750: #1d2021;",
    "$grey-800: #211f1e;": "$grey-800: #32302f;",
    "$grey-850: #121110;": "$grey-850: #1d2021;",
    "$grey-900: #0f0e0e;": "$grey-900: #1d2021;",
    "$grey-950: #0d0907;": "$grey-950: #1d2021;",
    "$links: #79b8c9;": "$links: #83a598;",
}.items():
    t = t.replace(old, new)
p.write_text(t)

# 2) links follow the variant
p = src / "src/sass/_colors.scss"
t = p.read_text()
t = t.replace(
    "$link:                                  $links;",
    "$link:                                  if($variant == 'light', $blue-dark, $blue-light);",
)
p.write_text(t)

# 3) window border is a palette colour, not a near-black mix
p = src / "src/sass/gtk/_colors-public.scss"
t = p.read_text()
t = t.replace(
    "$windows-border: if($variant == 'light', mix(black, $base, 35%), mix(black, $base, 80%));",
    "$windows-border: if($variant == 'light', #d5c4a1, #1d2021);",
)
for old, new in {
    "#FF9262": "#fe8019", "#FF793E": "#fe8019", "#F15D22": "#d65d0e",
    "#CF3B00": "#d65d0e", "#AC1800": "#af3a03",
    "#FFDB91": "#fabd2f", "#FFCA40": "#fabd2f", "#FAA41A": "#d79921",
    "#DE8800": "#d65d0e", "#C26C00": "#af3a03",
    "#FFFFA8": "#fbf1c7", "#FFFA7D": "#fabd2f", "#FFCE51": "#d79921",
    "#D1A023": "#d79921", "#A27100": "#b57614",
    "#A2F3BE": "#b8bb26", "#8ADBA6": "#8ec07c", "#73C48F": "#8ec07c",
    "#479863": "#689d6a", "#1C6D38": "#427b58",
    "#94A6FF": "#83a598", "#6A7CE0": "#83a598", "#3F51B5": "#458588",
    "#213397": "#458588", "#031579": "#076678",
    "#D25DE6": "#d3869b", "#B84ACB": "#d3869b", "#9C27B0": "#b16286",
    "#830E97": "#8f3f71", "#6A007E": "#8f3f71",
    "#9F9792": "#a89984", "#7B736E": "#928374", "#574F4A": "#665c54",
    "#463E39": "#504945", "#342C27": "#3c3836",
    "#EEE": "#fbf1c7", "#CCC": "#d5c4a1", "#AAA": "#a89984",
    "#888": "#928374", "#666": "#7c6f64",
    "#444": "#504945", "#222": "#282828", "#111": "#1d2021",
    "#474341": "#504945", "#403C3A": "#3c3836", "#393634": "#32302f",
    "#33302F": "#282828", "#2B2928": "#1d2021",
}.items():
    t = t.replace(old, new).replace(old.lower(), new)
p.write_text(t)

# 4) asset backgrounds
p = src / "assets.sh"
t = p.read_text()
t = t.replace(
    """      -Gruvbox)
        background_light='#f9f5d7'
        background_dark='#0f0e0e'
        background_dark_alt='#121110'
        titlebar_light='#fbf1c7'
        titlebar_dark='#0d0907'
        ;;""",
    """      -Gruvbox)
        background_light='#fbf1c7'
        background_dark='#1d2021'
        background_dark_alt='#282828'
        titlebar_light='#f2e5bc'
        titlebar_dark='#1d2021'
        ;;""",
)
t = t.replace(
    """      -Gruvbox)
        background_light='#f9f5d7'
        background_dark='#282524'
        background_dark_alt='#3c3836'
        titlebar_light='#fbf1c7'
        titlebar_dark='#242220'
        ;;""",
    """      -Gruvbox)
        background_light='#fbf1c7'
        background_dark='#282828'
        background_dark_alt='#3c3836'
        titlebar_light='#f2e5bc'
        titlebar_dark='#1d2021'
        ;;""",
)
p.write_text(t)

# 5) libadwaita fallback ramps (GNOME named colours)
ramps = {
    "$blue_1:": "#83a598", "$blue_2:": "#83a598", "$blue_3:": "#458588",
    "$blue_4:": "#458588", "$blue_5:": "#076678",
    "$green_1:": "#b8bb26", "$green_2:": "#b8bb26", "$green_3:": "#98971a",
    "$green_4:": "#79740e", "$green_5:": "#79740e",
    "$yellow_1:": "#fabd2f", "$yellow_2:": "#fabd2f", "$yellow_3:": "#d79921",
    "$yellow_4:": "#b57614", "$yellow_5:": "#b57614",
    "$orange_1:": "#fe8019", "$orange_2:": "#fe8019", "$orange_3:": "#d65d0e",
    "$orange_4:": "#af3a03", "$orange_5:": "#af3a03",
    "$red_1:": "#fb4934", "$red_2:": "#fb4934", "$red_3:": "#cc241d",
    "$red_4:": "#cc241d", "$red_5:": "#9d0006",
    "$purple_1:": "#d3869b", "$purple_2:": "#d3869b", "$purple_3:": "#b16286",
    "$purple_4:": "#8f3f71", "$purple_5:": "#8f3f71",
    "$brown_1:": "#d5c4a1", "$brown_2:": "#bdae93", "$brown_3:": "#a89984",
    "$brown_4:": "#928374", "$brown_5:": "#7c6f64",
    "$light_1:": "#ffffff", "$light_2:": "#fbf1c7", "$light_3:": "#ebdbb2",
    "$light_4:": "#d5c4a1", "$light_5:": "#bdae93",
    "$dark_1:": "#928374", "$dark_2:": "#7c6f64", "$dark_3:": "#665c54",
    "$dark_4:": "#504945", "$dark_5:": "#1d2021",
}
for f in ("src/sass/gtk/_colors-libadwaita.scss", "src/sass/libadwaita/_palette.scss"):
    p = src / f
    t = p.read_text()
    for key, value in ramps.items():
        t = re.sub(re.escape(key) + r"\s*#[0-9a-fA-F]{3,6};", f"{key} {value};", t)
    p.write_text(t)

for f in ("src/sass/libadwaita/apps/_other.scss", "src/sass/gtk/apps/_libadwaita.scss"):
    p = src / f
    t = p.read_text()
    t = t.replace("#202020", "#1d2021").replace("#1e1e1e", "#282828")
    p.write_text(t)
print("patched Colloid palette")
PATCH

if ! command -v sassc >/dev/null 2>&1; then
  SASSDIR="${COLLOID_SASS:-$HOME/.cache/colloid-sass}"
  mkdir -p "$SASSDIR"
  if [[ ! -x "$SASSDIR/node_modules/.bin/sass" ]]; then
    (cd "$SASSDIR" && npm install --no-save --no-audit --no-fund sass >/dev/null)
  fi
  mkdir -p "$SRC/.bin"
  cat > "$SRC/.bin/sassc" <<EOF
#!/usr/bin/env bash
args=()
while ((\$#)); do
  case "\$1" in
    -M) shift ;;
    -t) shift; [[ "\${1:-}" == expanded ]] && args+=(--style=expanded); shift ;;
    *) args+=("\$1"); shift ;;
  esac
done
exec "$SASSDIR/node_modules/.bin/sass" --no-source-map "\${args[@]}"
EOF
  chmod +x "$SRC/.bin/sassc"
  export PATH="$SRC/.bin:$PATH"
fi

(cd "$SRC" && ./install.sh -n Colloid -t yellow -c dark light --tweaks gruvbox -d "$DEST")
echo "installed: $DEST/Colloid-Yellow-Dark-Gruvbox and $DEST/Colloid-Yellow-Light-Gruvbox"
