#!/bin/sh
# Installs the Sehfan styles into the default profile of the installed Firefox.
# Restart Firefox afterwards.
set -eu
cd "$(dirname "$0")"

FF="$HOME/.config/mozilla/firefox"; [ -d "$FF" ] || FF="$HOME/.mozilla/firefox"
[ -f "$FF/installs.ini" ] || { echo "No Firefox profile found" >&2; exit 1; }
prof="$FF/$(sed -n 's/^Default=//p' "$FF/installs.ini" | head -n1)"

install -Dm644 userChrome.css  "$prof/chrome/userChrome.css"
install -Dm644 userContent.css "$prof/chrome/userContent.css"
# user.js turns on the pref Firefox needs to load the two stylesheets
grep -qs legacyUserProfileCustomizations "$prof/user.js" || cat user.js >> "$prof/user.js"
echo "Installed into $prof"
