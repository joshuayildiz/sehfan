#!/bin/sh
# Puts the Sehfan theme for Telegram Desktop where it is easy to find.
# Telegram has no setting file for themes, so the last step is by hand.
set -eu
cd "$(dirname "$0")"

D="${XDG_DATA_HOME:-$HOME/.local/share}/sehfan"
mkdir -p "$D"
cp sehfan.tdesktop-theme "$D/"
echo "Copied to $D/sehfan.tdesktop-theme"
echo "To apply: drag that file into Saved Messages in Telegram, click it,"
echo "then choose Apply This Theme and Keep Changes."
