#!/usr/bin/env python3
"""qc-pick — one overlay for both: drag a region or click a window.

Usage: qc-pick.py FRAME WINLIST OFFSET_X OFFSET_Y WIDTH HEIGHT
WINLIST lines: "x,y wxh" in global coordinates.
Prints "x,y wxh" in global coordinates and exits 0; exit 1 on cancel.
"""
import sys

import gi

gi.require_version("Gtk", "4.0")
gi.require_version("Gdk", "4.0")
from gi.repository import Gdk, GLib, Gtk

DIM = (0.0, 0.0, 0.0, 0.34)
OUTLINE = (1.0, 1.0, 1.0, 0.20)
HOVER_FILL = (1.0, 1.0, 1.0, 0.10)
HOVER_LINE = (1.0, 1.0, 1.0, 0.75)
SEL_FILL = (0.45, 0.70, 1.0, 0.12)
SEL_LINE = (1.0, 1.0, 1.0, 0.92)


def parse_rects(path, cx, cy, width, height):
    rects = []
    try:
        with open(path) as fh:
            for line in fh:
                line = line.strip()
                if not line:
                    continue
                geo, _, _ = line.partition(" ")
                try:
                    x, y = (int(v) for v in geo.split(","))
                    w, h = (int(v) for v in _.split("x"))
                except ValueError:
                    continue
                x, y = x - cx, y - cy
                if w < 8 or h < 8:
                    continue
                if x + w <= 0 or y + h <= 0 or x >= width or y >= height:
                    continue
                rects.append((x, y, w, h))
    except OSError:
        pass
    return rects


class Picker(Gtk.ApplicationWindow):
    def __init__(self, app, frame, rects, ox, oy, width, height):
        super().__init__(application=app)
        self.rects = rects
        self.ox, self.oy = ox, oy
        self.width, self.height = width, height
        self.anchor = None
        self.current = None
        self.hover = None
        self.dragging = False
        self.confirmed = False

        self.set_decorated(False)
        self.set_title("qc-pick")
        self.set_default_size(width, height)
        self.set_resizable(False)

        picture = Gtk.Picture.new_for_filename(frame)
        picture.set_content_fit(Gtk.ContentFit.FILL)
        picture.set_can_shrink(True)

        self.area = Gtk.DrawingArea()
        self.area.set_hexpand(True)
        self.area.set_vexpand(True)
        self.area.set_draw_func(self.draw)
        self.area.set_cursor(Gdk.Cursor.new_from_name("crosshair"))

        overlay = Gtk.Overlay()
        overlay.set_child(picture)
        overlay.add_overlay(self.area)
        self.set_child(overlay)

        drag = Gtk.GestureDrag()
        drag.connect("drag-begin", self.on_begin)
        drag.connect("drag-update", self.on_update)
        drag.connect("drag-end", self.on_end)
        self.area.add_controller(drag)

        motion = Gtk.EventControllerMotion()
        motion.connect("motion", self.on_motion)
        self.area.add_controller(motion)

        keys = Gtk.EventControllerKey()
        keys.connect("key-pressed", self.on_key)
        self.add_controller(keys)

        self.fullscreen()

    # ---- helpers ----
    def rect_at(self, x, y):
        best = None
        for r in self.rects:
            if r[0] <= x <= r[0] + r[2] and r[1] <= y <= r[1] + r[3]:
                best = r  # later entries are drawn on top
        return best

    def selection(self):
        if not self.anchor or not self.current:
            return None
        x0, y0 = self.anchor
        x1, y1 = self.current
        x, y = min(x0, x1), min(y0, y1)
        w, h = abs(x1 - x0), abs(y1 - y0)
        if w < 4 or h < 4:
            return None
        return (int(x), int(y), int(w), int(h))

    def finish(self, rect):
        if rect and not self.confirmed:
            self.confirmed = True
            gx, gy = rect[0] + self.ox, rect[1] + self.oy
            print(f"{gx},{gy} {rect[2]}x{rect[3]}", flush=True)
        self.get_application().quit()

    # ---- events ----
    def on_begin(self, gesture, x, y):
        self.anchor = (x, y)
        self.current = (x, y)
        self.dragging = True
        self.hover = None
        self.area.queue_draw()

    def on_update(self, gesture, ox, oy):
        if not self.anchor:
            return
        self.current = (self.anchor[0] + ox, self.anchor[1] + oy)
        self.area.queue_draw()

    def on_end(self, gesture, ox, oy):
        self.dragging = False
        rect = self.selection()
        if rect:
            self.finish(rect)
            return
        # a click: pick the smallest window under the cursor
        hit = self.rect_at(self.anchor[0], self.anchor[1]) if self.anchor else None
        if hit:
            self.finish(hit)
        else:
            self.get_application().quit()

    def on_motion(self, controller, x, y):
        if self.dragging:
            return
        hit = self.rect_at(x, y)
        if hit != self.hover:
            self.hover = hit
            self.area.queue_draw()

    def on_key(self, controller, keyval, keycode, state):
        if keyval == Gdk.KEY_Escape:
            self.get_application().quit()
            return True
        if keyval in (Gdk.KEY_Return, Gdk.KEY_KP_Enter, Gdk.KEY_space):
            rect = self.selection() or self.hover
            if rect:
                self.finish(rect)
                return True
        return False

    # ---- painting ----
    def draw(self, area, cr, width, height):
        cr.set_source_rgba(*DIM)
        cr.paint()

        cr.set_line_width(1.0)
        for r in self.rects:
            cr.set_source_rgba(*OUTLINE)
            cr.rectangle(r[0] + 0.5, r[1] + 0.5, r[2] - 1, r[3] - 1)
            cr.stroke()

        if self.hover and not self.dragging:
            r = self.hover
            cr.set_source_rgba(*HOVER_FILL)
            cr.rectangle(*r)
            cr.fill()
            cr.set_source_rgba(*HOVER_LINE)
            cr.set_line_width(2.0)
            cr.rectangle(r[0] + 1, r[1] + 1, r[2] - 2, r[3] - 2)
            cr.stroke()

        sel = self.selection()
        if sel:
            cr.set_source_rgba(*SEL_FILL)
            cr.rectangle(*sel)
            cr.fill()
            cr.set_source_rgba(*SEL_LINE)
            cr.set_line_width(1.5)
            cr.rectangle(sel[0] + 0.5, sel[1] + 0.5, sel[2] - 1, sel[3] - 1)
            cr.stroke()

            cr.set_source_rgba(1, 1, 1, 0.9)
            cr.select_font_face("monospace")
            cr.set_font_size(14)
            cr.move_to(sel[0] + 6, sel[1] + 18)
            cr.show_text(f"{sel[2]} × {sel[3]}")


class App(Gtk.Application):
    def __init__(self, frame, rects, ox, oy, width, height):
        super().__init__(application_id="dev.duxlabs.qcpick")
        self.frame = frame
        self.rects = rects
        self.ox, self.oy = ox, oy
        self.width, self.height = width, height
        self.win = None

    def do_activate(self):
        if self.win is None:
            self.win = Picker(self, self.frame, self.rects, self.ox, self.oy, self.width, self.height)
        self.win.present()


def main():
    if len(sys.argv) != 7:
        print(__doc__, file=sys.stderr)
        return 2
    frame, winlist = sys.argv[1], sys.argv[2]
    ox, oy, width, height = (int(v) for v in sys.argv[3:7])
    rects = parse_rects(winlist, ox, oy, width, height)
    GLib.set_prgname("qc-pick")
    app = App(frame, rects, ox, oy, width, height)
    return app.run([])


if __name__ == "__main__":
    sys.exit(main())
