#!/bin/sh
# Installs the Sehfan theme for Ghostty and selects it.
set -eu
cd "$(dirname "$0")"

install -Dm644 sehfan     "$HOME/.config/ghostty/themes/sehfan"
install -Dm644 sehfan.css "$HOME/.config/ghostty/sehfan.css"

G="$HOME/.config/ghostty/config"
if grep -qs '^theme *=' "$G"; then
	sed -i 's/^theme *=.*/theme = sehfan/' "$G"
else
	echo 'theme = sehfan' >> "$G"
fi
# tab bar colors
grep -qs '^gtk-custom-css *=.*sehfan.css' "$G" || echo "gtk-custom-css = $HOME/.config/ghostty/sehfan.css" >> "$G"

echo "Installed. Restart Ghostty to pick up the window and tab bar colors."
