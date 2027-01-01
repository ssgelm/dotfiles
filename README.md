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

The sway config is for the sway window manager.  Symlink `~/.config/sway/config` to `sway/config` in this repo: the config follows that symlink to find its scripts and lock screen image, so the repo can be cloned anywhere (as long as the path has no spaces).

The gestures depend on:

* `ydotool`, with its user service running (`systemctl --user enable --now ydotool`) and write access to `/dev/uinput` (on Debian, add your user to the `input` group)
* `jq`
* `python3`, and read access to `/dev/input` for the four finger click (also the `input` group)

Locking depends on `swaylock` and `swayidle`.

The font is Adwaita Sans (`fonts-adwaita-sans`).

waybar
------

Status bar for sway.  Symlink `~/.config/waybar` to the `waybar` directory in this repo.  Click the CPU, wifi, weather or clock items to expand them.

* Depends on `waybar`, `libsecret-tools`, `fonts-font-awesome`, `wireplumber` and the Adwaita Sans font (`fonts-adwaita-sans`, or `fonts-inter` as a fallback)
* Weather needs an OpenWeatherMap API key in the keyring: `secret-tool store --label="Waybar OpenWeatherMap" service waybar-openweathermap`
* Gmail needs an app password in the keyring, see the top of `waybar/gmail.py`
* The CPU temperature sensor path in `waybar/config.jsonc` is specific to my laptop

dunst
-----

Notification theme that matches sway and waybar.  Symlink `~/.config/dunst/dunstrc` to `dunst/dunstrc` in this repo.  Uses the Adwaita Sans font and `gnome-icon-theme`.

fuzzel
------

App launcher for sway, on `$mod+p` (apps) and `$mod+d` (apps and commands).  Symlink `~/.config/fuzzel` to the `fuzzel` directory in this repo.  Uses the Adwaita Sans font and `gnome-icon-theme`.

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
