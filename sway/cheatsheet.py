#!/usr/bin/python3 -I
"""Show cheatsheet.png on top of everything. Escape, a click or running this again closes it."""
import os

import gi

gi.require_version("Gtk", "3.0")
gi.require_version("Gdk", "3.0")
from gi.repository import Gdk, GdkPixbuf, GLib, Gtk  # noqa: E402

IMAGE = os.path.join(os.path.dirname(os.path.realpath(__file__)), "cheatsheet.png")
WIDTH = 0.92  # of the screen


class Cheatsheet(Gtk.Application):
    def do_activate(self):
        # Gtk.Application passes a second run on to the first one
        if self.get_windows():
            self.quit()
            return
        pixbuf = GdkPixbuf.Pixbuf.new_from_file(IMAGE)
        screen = Gdk.Display.get_default().get_monitor(0).get_geometry()
        scale = min(screen.width * WIDTH / pixbuf.get_width(), screen.height * WIDTH / pixbuf.get_height())

        def draw(_, cr):
            cr.scale(scale, scale)
            Gdk.cairo_set_source_pixbuf(cr, pixbuf, 0, 0)
            cr.paint()

        area = Gtk.DrawingArea()
        area.set_size_request(int(pixbuf.get_width() * scale), int(pixbuf.get_height() * scale))
        area.connect("draw", draw)
        window = Gtk.ApplicationWindow(application=self, title="Sway cheatsheet", decorated=False, resizable=False)
        window.add_events(Gdk.EventMask.BUTTON_PRESS_MASK)
        window.connect("button-press-event", lambda *_: self.quit())
        window.connect("key-press-event", lambda _, e: e.keyval == Gdk.KEY_Escape and self.quit())
        window.add(area)
        window.show_all()


GLib.set_prgname("sway-cheatsheet")  # becomes the app_id that the sway config matches
Cheatsheet(application_id="local.sway.cheatsheet").run()
