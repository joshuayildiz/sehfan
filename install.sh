#!/bin/sh
# Installs Sehfan ports. With no arguments it asks which ones; nothing is
# selected by default.
#
#   ./install.sh                 ask
#   ./install.sh all             install every port
#   ./install.sh ghostty zed     install the named ports
set -u
cd "$(dirname "$0")"

PORTS="nvim vscode zed sublime-text sublime-merge claude-code ghostty firefox telegram slack kde konsole alacritty btop wallpaper"

label() {
	case $1 in
		nvim)          echo "Neovim" ;;
		vscode)        echo "VS Code" ;;
		zed)           echo "Zed" ;;
		sublime-text)  echo "Sublime Text" ;;
		sublime-merge) echo "Sublime Merge" ;;
		claude-code)   echo "Claude Code (terminal)" ;;
		ghostty)       echo "Ghostty" ;;
		firefox)       echo "Firefox" ;;
		telegram)      echo "Telegram Desktop" ;;
		slack)         echo "Slack" ;;
		kde)           echo "KDE Plasma 6" ;;
		konsole)       echo "Konsole" ;;
		alacritty)     echo "Alacritty" ;;
		btop)          echo "btop" ;;
		wallpaper)     echo "Wallpaper" ;;
	esac
}

# resolve one token (a number, a port name, or "all") to port names
resolve() {
	case $1 in
		a|A|all|ALL) echo "$PORTS"; return ;;
	esac
	i=0
	for p in $PORTS; do
		i=$((i + 1))
		if [ "$1" = "$i" ] || [ "$1" = "$p" ]; then echo "$p"; return; fi
	done
	echo "Unknown port: $1" >&2
	return 1
}

if [ $# -gt 0 ]; then
	choice="$*"
else
	echo "Sehfan ports:"
	i=0
	for p in $PORTS; do
		i=$((i + 1))
		printf '  %d) %s\n' "$i" "$(label "$p")"
	done
	echo "  a) all"
	printf 'Install which? Numbers separated by spaces, "a" for all, Enter for none: '
	read -r choice || choice=""
fi

selected=""
for token in $(echo "$choice" | tr ',' ' '); do
	names=$(resolve "$token") || exit 1
	for n in $names; do
		case " $selected " in *" $n "*) ;; *) selected="$selected $n" ;; esac
	done
done

if [ -z "$selected" ]; then
	echo "Nothing selected."
	exit 0
fi

failed=""
for p in $selected; do
	echo
	echo "== $(label "$p")"
	sh "themes/$p/install.sh" || failed="$failed $p"
done

if [ -n "$failed" ]; then
	echo
	echo "Failed:$failed" >&2
	exit 1
fi
