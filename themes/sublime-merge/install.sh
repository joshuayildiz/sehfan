#!/bin/sh
# Installs the Sehfan theme for Sublime Merge and selects it.
set -eu
cd "$(dirname "$0")"
. ../../lib/sublime-pref.sh

D="$(sublime_dir "Sublime Merge" sublime-merge)/Packages"
mkdir -p "$D/Sehfan" "$D/User"
cp Sehfan.sublime-theme ./*.sublime-settings "Widget - Sehfan.hidden-color-scheme" "$D/Sehfan/"
# the color scheme is shared with the Sublime Text port
cp ../sublime-text/Sehfan.sublime-color-scheme "$D/Sehfan/"

P="$D/User/Preferences.sublime-settings"
set_pref "$P" theme "Sehfan.sublime-theme"
set_pref "$P" color_scheme "Sehfan.sublime-color-scheme"
echo "Installed into $D/Sehfan"
