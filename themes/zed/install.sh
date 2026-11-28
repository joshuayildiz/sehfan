#!/bin/sh
# Installs the Sehfan theme for Zed.
set -eu
cd "$(dirname "$0")"

Z="${XDG_CONFIG_HOME:-$HOME/.config}/zed/themes"
mkdir -p "$Z"
cp themes/sehfan.json "$Z/"
echo "Installed into $Z. Pick Sehfan in the theme selector."
