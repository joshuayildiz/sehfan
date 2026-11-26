#!/bin/sh
# Installs the Sehfan colorscheme into the Neovim config directory.
set -eu
cd "$(dirname "$0")"

N="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"
mkdir -p "$N/colors" "$N/lua/sehfan" "$N/lua/lualine/themes"
cp colors/sehfan.vim "$N/colors/"
cp lua/sehfan/*.lua "$N/lua/sehfan/"
cp lua/lualine/themes/sehfan.lua "$N/lua/lualine/themes/"
echo "Installed into $N. Select it with: vim.cmd.colorscheme(\"sehfan\")"
