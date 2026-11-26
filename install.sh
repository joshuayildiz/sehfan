#!/bin/sh
# Installs and applies the Sehfan colorscheme on KDE Plasma 6 (CachyOS).
set -eu
cd "$(dirname "$0")"

install -Dm644 kde/Sehfan.colors          "$HOME/.local/share/color-schemes/Sehfan.colors"
install -Dm644 konsole/Sehfan.colorscheme "$HOME/.local/share/konsole/Sehfan.colorscheme"
install -Dm644 konsole/Sehfan.profile     "$HOME/.local/share/konsole/Sehfan.profile"
install -Dm644 ghostty/sehfan             "$HOME/.config/ghostty/themes/sehfan"
install -Dm644 alacritty/sehfan.toml      "$HOME/.config/alacritty/sehfan.toml"
install -Dm644 btop/sehfan.theme          "$HOME/.config/btop/themes/sehfan.theme"
install -Dm644 nvim/sehfan.lua            "$HOME/.config/nvim/lua/plugins/sehfan.lua"

# Point each app at the theme (safe to run again)
G="$HOME/.config/ghostty/config"
if grep -qs '^theme *=' "$G"; then sed -i 's/^theme *=.*/theme = sehfan/' "$G"; else echo 'theme = sehfan' >> "$G"; fi

A="$HOME/.config/alacritty/alacritty.toml"
touch "$A"
if ! grep -q 'sehfan.toml' "$A"; then
	# drop inline [colors*] tables (they would override the import), then import the theme
	awk '/^\[/{skip = ($0 ~ /^\[colors/)} !skip' "$A" > "$A.tmp"
	if grep -q '^\[general\]' "$A.tmp"; then
		sed -i '0,/^\[general\]/s//[general]\nimport = ["~\/.config\/alacritty\/sehfan.toml"]/' "$A.tmp"
	else
		printf '[general]\nimport = ["~/.config/alacritty/sehfan.toml"]\n\n' | cat - "$A.tmp" > "$A.tmp2" && mv "$A.tmp2" "$A.tmp"
	fi
	mv "$A.tmp" "$A"
fi

[ -f "$HOME/.config/btop/btop.conf" ] && sed -i 's/^color_theme = .*/color_theme = "sehfan"/' "$HOME/.config/btop/btop.conf"

plasma-apply-colorscheme Sehfan
kwriteconfig6 --file kdeglobals --group General --key AccentColor "172,138,140"
# Breeze decoration follows the color scheme (Aurorae themes have baked-in colors)
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key library org.kde.breeze
kwriteconfig6 --file kwinrc --group org.kde.kdecoration2 --key theme Breeze
qdbus6 org.kde.KWin /KWin reconfigure >/dev/null 2>&1 || true
kwriteconfig6 --file konsolerc --group "Desktop Entry" --key DefaultProfile Sehfan.profile

# Firefox: styles go into the default profile of the installed Firefox (restart Firefox to apply)
FF="$HOME/.config/mozilla/firefox"; [ -d "$FF" ] || FF="$HOME/.mozilla/firefox"
if [ -f "$FF/installs.ini" ]; then
	prof="$FF/$(sed -n 's/^Default=//p' "$FF/installs.ini" | head -n1)"
	install -Dm644 firefox/userChrome.css  "$prof/chrome/userChrome.css"
	install -Dm644 firefox/userContent.css "$prof/chrome/userContent.css"
	grep -qs legacyUserProfileCustomizations "$prof/user.js" || cat firefox/user.js >> "$prof/user.js"
fi

# Wallpaper
install -Dm644 wallpaper/sehfan.png "$HOME/.local/share/wallpapers/sehfan.png"
plasma-apply-wallpaperimage "$HOME/.local/share/wallpapers/sehfan.png"
