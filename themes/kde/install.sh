#!/bin/sh
# Installs and applies the Sehfan color scheme on KDE Plasma 6.
set -eu
cd "$(dirname "$0")"

install -Dm644 Sehfan.colors "$HOME/.local/share/color-schemes/Sehfan.colors"

plasma-apply-colorscheme Sehfan
kwriteconfig6 --file kdeglobals --group General --key AccentColor "172,138,140"
# Breeze decoration follows the color scheme (Aurorae themes have baked-in colors)
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.breeze
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme Breeze
qdbus6 org.kde.KWin /KWin reconfigure >/dev/null 2>&1 || true
