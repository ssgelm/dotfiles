#!/usr/bin/python3 -I
"""Run a command if the touchpad is pressed and a given app is focused.

Usage: four-finger-click.py <app prefix> <command> [args...]

The prefix is matched against the app_id (class for Xwayland), ignoring case.

Sway can't bind a four finger click, but a four finger hold gesture ends when
the pad is clicked as well as when the fingers lift. Checking the button state
at that moment tells the two apart.
"""
import fcntl
import glob
import json
import subprocess
import sys

BTN_LEFT = 0x110
KEY_BYTES = 96
EVIOCGKEY = 0x80000000 | (KEY_BYTES << 16) | (ord("E") << 8) | 0x18


def pressed(device):
    keys = bytearray(KEY_BYTES)
    with open(device, "rb", buffering=0) as f:
        fcntl.ioctl(f, EVIOCGKEY, keys)
    return bool(keys[BTN_LEFT // 8] >> (BTN_LEFT % 8) & 1)


def focused_app(node):
    if node.get("focused"):
        return node.get("app_id") or node.get("window_properties", {}).get("class") or ""
    children = node.get("nodes", []) + node.get("floating_nodes", [])
    return next((app for c in children if (app := focused_app(c)) is not None), None)


for name in glob.glob("/sys/class/input/event*/device/name"):
    with open(name) as f:
        is_touchpad = "touchpad" in f.read().lower()
    if is_touchpad and pressed("/dev/input/" + name.split("/")[4]):
        tree = json.loads(subprocess.check_output(["swaymsg", "-t", "get_tree"]))
        if (focused_app(tree) or "").lower().startswith(sys.argv[1].lower()):
            sys.exit(subprocess.call(sys.argv[2:]))
        break
