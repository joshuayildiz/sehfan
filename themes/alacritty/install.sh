#!/bin/sh
# Installs the Sehfan theme for Alacritty and imports it from the Alacritty
# config (safe to run again).
set -eu
cd "$(dirname "$0")"

install -Dm644 sehfan.toml "$HOME/.config/alacritty/sehfan.toml"

A="$HOME/.config/alacritty/alacritty.toml"
touch "$A"
if ! grep -q 'sehfan.toml' "$A"; then
	# drop inline [colors*] tables (they would override the import), then import the theme
	awk '/^\[/{skip = ($0 ~ /^\[colors/)} !skip' "$A" > "$A.tmp"
	if grep -q '^\[general\]' "$A.tmp"; then
		sed -i '0,/^\[general\]/s//[general]\nimport = ["~\/.config\/alacritty\/sehfan.toml"]/' "$A.tmp"
	else
		printf '[general]\nimport = ["~/.config/alacritty/sehfan.toml"]\n\n' | cat - "$A.tmp" > "$A.tmp2" && mv "$A.tmp2" "$A.tmp"
	fi
	mv "$A.tmp" "$A"
fi
echo "Installed. Open a new Alacritty window to see it."
