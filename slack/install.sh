#!/bin/sh
# Prints the Sehfan theme for Slack. Slack keeps themes in your account, not in
# a file, so the last step is by hand.
set -eu
cd "$(dirname "$0")"

theme=$(cat sehfan.txt)
echo "$theme"
if command -v wl-copy >/dev/null 2>&1 && [ -n "${WAYLAND_DISPLAY:-}" ]; then
	printf '%s' "$theme" | wl-copy && echo "Copied to the clipboard."
elif command -v xclip >/dev/null 2>&1 && [ -n "${DISPLAY:-}" ]; then
	printf '%s' "$theme" | xclip -selection clipboard && echo "Copied to the clipboard."
elif command -v pbcopy >/dev/null 2>&1; then
	printf '%s' "$theme" | pbcopy && echo "Copied to the clipboard."
fi
echo "To apply: in Slack open Preferences > Appearance, set the color mode to"
echo "Dark, then under Custom theme choose Import theme and paste the line above."
