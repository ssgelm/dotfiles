dotfiles
========

A few of my dotfiles.  Vim dotfiles can be found in https://github.com/ssgelm/vim_dotfiles

Setup
-----

Run `./install.sh` on Debian to link the sway desktop configs below, install what they need and set up keyd.  It asks before using `sudo` and never replaces existing files in your home directory.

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

Locking depends on `hyprlock` and `swayidle`, with `swaylock` as a fallback.  Unlocking with a fingerprint needs `fprintd` and an enrolled finger (`fprintd-enroll`).

Screenshots depend on `grim`, `slurp` and `wl-clipboard`.  The brightness and volume keys use `swayosd`, falling back to `brightnessctl` and `wireplumber`.

`$mod+/` shows a cheatsheet of the shortcuts, using `python3-gi`.  To change it, edit `sway/cheatsheet.html` and render it with the command at the top of that file.

The clipboard history on `$mod+Shift+v` depends on `cliphist`.  It is kept in memory and leaves out passwords from apps that mark them as such.  Run `sway/clipboard.sh wipe` to clear it.

The emoji picker on `$mod+.` depends on `rofimoji`, `fuzzel`, `wl-clipboard`, `ydotool` and `fonts-noto-color-emoji`.

The Tailscale tray icon can only change settings after `sudo tailscale set --operator=$USER`.

The font is Adwaita Sans (`fonts-adwaita-sans`), and the icons are `papirus-icon-theme`.

waybar
------

Status bar for sway.  Symlink `~/.config/waybar` to the `waybar` directory in this repo.  Click the CPU, wifi, weather or clock items to expand them.

* Depends on `waybar`, `libsecret-tools`, `fonts-font-awesome`, `wireplumber` and the Adwaita Sans font (`fonts-adwaita-sans`, or `fonts-inter` as a fallback)
* Weather needs an OpenWeatherMap API key in the keyring: `secret-tool store --label="Waybar OpenWeatherMap" service waybar-openweathermap`
* Gmail needs an app password in the keyring, see the top of `waybar/gmail.py`
* The CPU temperature sensor path in `waybar/config.jsonc` is specific to my laptop

dunst
-----

Notification theme that matches sway and waybar.  Symlink `~/.config/dunst/dunstrc` to `dunst/dunstrc` in this repo.  Uses the Adwaita Sans font and `papirus-icon-theme`.

fuzzel
------

App launcher for sway, on `$mod+p` (apps) and `$mod+d` (apps and commands).  Symlink `~/.config/fuzzel` to the `fuzzel` directory in this repo.  Uses the Adwaita Sans font and `papirus-icon-theme`.

swayosd
-------

On screen display for the brightness and volume keys.  Symlink `~/.config/swayosd` to the `swayosd` directory in this repo.

keyd
----

Makes Caps Lock and left Ctrl send Escape when tapped.  This is a system service, so the files are copied instead of linked:

    sudo apt install keyd
    sudo install -Dm644 keyd/default.conf /etc/keyd/default.conf
    sudo install -Dm644 keyd/local-overrides.quirks /etc/libinput/local-overrides.quirks
    sudo systemctl enable --now keyd
    sudo systemctl restart keyd

Log out and back in for the second file to apply.  If the keyboard ever stops responding, press Backspace, Escape and Enter together to stop keyd.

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
