#!/bin/sh
# Installs the Sehfan theme and color scheme for Sublime Text and selects them.
set -eu
cd "$(dirname "$0")"
. ../../lib/sublime-pref.sh

D="$(sublime_dir "Sublime Text" sublime-text)/Packages"
mkdir -p "$D/Sehfan" "$D/User"
cp Sehfan.sublime-color-scheme Sehfan.sublime-theme \
	"Widget - Sehfan.sublime-settings" "Widget - Sehfan.hidden-color-scheme" "$D/Sehfan/"

P="$D/User/Preferences.sublime-settings"
set_pref "$P" theme "Sehfan.sublime-theme"
set_pref "$P" color_scheme "Sehfan.sublime-color-scheme"
echo "Installed into $D/Sehfan"
