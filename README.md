dotfiles
========

A few of my dotfiles.  Vim dotfiles can be found in https://github.com/ssgelm/vim_dotfiles

Xresources
----------

The Xresources file adds the IR\_Black color scheme to urxvt.

i3
--

The i3 config is for the i3 window manager

sway
----

The sway config is for the sway window manager.  It expects this repo to be cloned to `~/sg/dotfiles`, since the touchpad gestures run scripts from `~/sg/dotfiles/sway`.

The gestures depend on:

* `ydotool`, with its user service running (`systemctl --user enable --now ydotool`) and write access to `/dev/uinput` (on Debian, add your user to the `input` group)
* `jq`
* `python3`, and read access to `/dev/input` for the four finger click (also the `input` group)

emacs{,.d}
----------

Emacs configs

irbrc
-----

Some configs to make irb more usable

screenrc
--------

In case I don't want to use tmux for some reason I have a screenrc

tmux.conf
---------

Config for tmux.  Makes it look much nicer (and behave a bit more like screen)
