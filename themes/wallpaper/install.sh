#!/bin/sh
# Installs the Sehfan wallpaper and, on KDE Plasma, sets it.
set -eu
cd "$(dirname "$0")"

W="${XDG_DATA_HOME:-$HOME/.local/share}/wallpapers/sehfan.png"
install -Dm644 sehfan.png "$W"
if command -v plasma-apply-wallpaperimage >/dev/null 2>&1; then
	plasma-apply-wallpaperimage "$W"
else
	echo "Copied to $W. Set it as the wallpaper in your desktop's settings."
fi
