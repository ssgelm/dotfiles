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

The sway config is for the sway window manager.  Symlink `~/.config/sway/config` to `sway/config` in this repo: the touchpad gestures follow that symlink to find their scripts, so the repo can be cloned anywhere (as long as the path has no spaces).

The gestures depend on:

* `ydotool`, with its user service running (`systemctl --user enable --now ydotool`) and write access to `/dev/uinput` (on Debian, add your user to the `input` group)
* `jq`
* `python3`, and read access to `/dev/input` for the four finger click (also the `input` group)

Locking depends on `swaylock` and `swayidle`.  The lock screen image is `~/.config/i3/debian.png`, which isn't in this repo.

waybar
------

Status bar for sway.  Symlink `~/.config/waybar` to the `waybar` directory in this repo.  Click the CPU, wifi, weather or clock items to expand them.

* Depends on `waybar`, `libsecret-tools`, `fonts-font-awesome`, `wireplumber` and the Adwaita Sans font (`fonts-adwaita-sans`, or `fonts-inter` as a fallback)
* Weather needs an OpenWeatherMap API key in the keyring: `secret-tool store --label="Waybar OpenWeatherMap" service waybar-openweathermap`
* Gmail needs an app password in the keyring, see the top of `waybar/gmail.py`
* The CPU temperature sensor path in `waybar/config.jsonc` is specific to my laptop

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
