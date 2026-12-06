# DMS shell patch — Escape closes popouts

Dank Dash/Nir/ControlCenter wrap content in `Widgets/DPopoutHost.qml`. The
focus helper that closes a popout on Escape is disabled when the content sets
`contentHandlesKeys: true` (the dash does), so Escape did nothing there.

Patch adds a `Keys.onPressed` handler on the popout content container: content
gets the key first (dash: back/close detail), otherwise the popout closes.

Apply after a DMS update (paths relative to the installed shell dir):

```bash
cd ~/.local/share/dms/dms
patch -p1 < ~/dotfiles/patches/dms-shell-esc.patch
systemctl --user restart dms
```
