#!/bin/bash
# Set up the sway desktop from this repo on Debian. Safe to run again: existing files are
# never replaced. Usage: install.sh [--links-only]
set -euo pipefail
repo=$(dirname "$(readlink -f "$0")")

packages=(
    sway swaybg swayidle swaylock hyprlock swayosd waybar fuzzel dunst ghostty tmux
    xwayland x11-xserver-utils dex i3-wm policykit-1-gnome network-manager-applet
    ydotool keyd jq python3 python3-gi gir1.2-gtk-3.0 brightnessctl wireplumber
    grim slurp wl-clipboard cliphist rofimoji libsecret-tools fprintd
    xdg-desktop-portal-wlr xdg-desktop-portal-gtk
    fonts-adwaita-sans fonts-font-awesome fonts-noto-color-emoji
    papirus-icon-theme
)

link() {  # link <path in repo> <path in home>
    local from=$repo/$1 to=$HOME/$2
    if [[ $(readlink -f "$to") == "$from" ]]; then
        echo "ok       ~/$2"
    elif [[ -e $to || -L $to ]]; then
        echo "SKIPPED  ~/$2 already exists, move it away and run this again"
    else
        mkdir -p "$(dirname "$to")"
        ln -sr "$from" "$to"
        echo "linked   ~/$2"
    fi
}

ask() {
    local reply
    read -rp "$1 [y/N] " reply
    [[ $reply == [yY]* ]]
}

link sway/config     .config/sway/config
link waybar          .config/waybar
link fuzzel          .config/fuzzel
link swayosd         .config/swayosd
link dunst/dunstrc   .config/dunst/dunstrc
link ghostty/config  .config/ghostty/config
link tmux.conf       .tmux.conf
link Xresources      .Xresources
[[ ${1:-} == --links-only ]] && exit

missing=()
for package in "${packages[@]}"; do
    [[ $(dpkg-query -Wf '${db:Status-Status}' "$package" 2>/dev/null) == installed ]] || missing+=("$package")
done
if (( ${#missing[@]} )); then
    echo; echo "Missing packages: ${missing[*]}"
    ask "Install them?" && sudo apt install "${missing[@]}"
fi

same() { cmp -s "$repo/$1" "$2"; }
if ! same keyd/default.conf /etc/keyd/default.conf ||
   ! same keyd/local-overrides.quirks /etc/libinput/local-overrides.quirks; then
    echo; echo "keyd sends Escape when Caps Lock or left Ctrl is tapped."
    if ask "Copy its config to /etc, replacing what is there, and start it?"; then
        sudo install -Dm644 "$repo/keyd/default.conf" /etc/keyd/default.conf
        sudo install -Dm644 "$repo/keyd/local-overrides.quirks" /etc/libinput/local-overrides.quirks
        sudo systemctl enable keyd
        sudo systemctl restart keyd
    fi
fi

if ! id -nG "$USER" | grep -qw input; then
    echo; echo "The touchpad gestures need your user in the input group."
    ask "Add it?" && sudo usermod -aG input "$USER"
fi
systemctl --user enable --now ydotool || echo "ydotool did not start, try again after logging back in"

cat <<'NOTES'

Left to do by hand, see README.md:
  - store the Gmail and OpenWeatherMap keys with secret-tool
  - enroll a finger with fprintd-enroll
  - sudo tailscale set --operator=$USER
  - log out and back in
NOTES
