#!/bin/sh
# Installs the Sehfan color scheme and profile for Konsole and makes the
# profile the default (safe to run again).
set -eu
cd "$(dirname "$0")"

install -Dm644 Sehfan.colorscheme "$HOME/.local/share/konsole/Sehfan.colorscheme"
install -Dm644 Sehfan.profile     "$HOME/.local/share/konsole/Sehfan.profile"

kwriteconfig6 --file konsolerc --group "Desktop Entry" --key DefaultProfile Sehfan.profile
echo "Installed. Open a new Konsole window to see it."
