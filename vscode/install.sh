#!/bin/sh
# Installs the Sehfan theme as an unpacked VS Code extension.
set -eu
cd "$(dirname "$0")"

E="$HOME/.vscode/extensions/sehfan"
mkdir -p "$E/themes"
cp package.json README.md LICENSE "$E/"
cp themes/Sehfan-color-theme.json "$E/themes/"
echo "Installed into $E. Restart VS Code and pick Sehfan in the theme selector."
