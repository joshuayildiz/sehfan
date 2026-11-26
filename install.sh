#!/bin/sh
# Installs the Sehfan theme for Ghostty and selects it.
set -eu
cd "$(dirname "$0")"

install -Dm644 sehfan "$HOME/.config/ghostty/themes/sehfan"

G="$HOME/.config/ghostty/config"
if grep -qs '^theme *=' "$G"; then
	sed -i 's/^theme *=.*/theme = sehfan/' "$G"
else
	echo 'theme = sehfan' >> "$G"
fi
echo "Installed. Reload Ghostty's config (ctrl+shift+,) or open a new window."
