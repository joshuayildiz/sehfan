#!/bin/sh
# Installs the Sehfan theme for btop and selects it.
set -eu
cd "$(dirname "$0")"

install -Dm644 sehfan.theme "$HOME/.config/btop/themes/sehfan.theme"

B="$HOME/.config/btop/btop.conf"
if [ -f "$B" ]; then
	sed -i 's/^color_theme = .*/color_theme = "sehfan"/' "$B"
	echo "Installed and selected."
else
	echo "Installed. Pick sehfan under Options > Color theme in btop."
fi
