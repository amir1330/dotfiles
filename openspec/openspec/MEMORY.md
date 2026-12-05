## 2026-12-06 — один пикер: регион или окно

- `$mod+Shift+s` → `qc-shot.sh pick` → `qc-pick.py` (GTK4/PyGObject): полноэкранный оверлей с замороженным кадром, затемнение, рамки окон; drag = регион, клик по окну = окно. Кроп берётся из того же кадра, открывается в аннотаторе.
- Аннотатор центрируется сразу правилом `for_window [title="Quick Capture"] floating enable, move position center` (без отложенного swaymsg-фолбэка).
- Раньше: slurp не умеет и свободный регион, и выбор окна в одном вызове (`-r` ограничивает выбор прямоугольниками). DMS HUD тоже только регион.
- `qc-pick.py` — в dotfiles `sway/.config/sway/scripts/qc-pick.py`; зависимости: python-gobject, gtk4 (уже были).

