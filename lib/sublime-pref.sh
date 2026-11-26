# set_pref FILE KEY VALUE
# Sets "KEY": "VALUE" in a Sublime settings file, keeping comments and other
# keys (the files are JSON with comments, so no JSON tool can rewrite them).
set_pref() {
	f=$1 k=$2 v=$3
	if [ ! -s "$f" ]; then
		mkdir -p "$(dirname "$f")"
		printf '{\n\t"%s": "%s",\n}\n' "$k" "$v" > "$f"
	elif grep -q "^[[:space:]]*\"$k\"[[:space:]]*:" "$f"; then
		sed "s|^\([[:space:]]*\"$k\"[[:space:]]*:\).*|\1 \"$v\",|" "$f" > "$f.tmp" && mv "$f.tmp" "$f"
	else
		awk -v k="$k" -v v="$v" '{print} !done && /^[[:space:]]*\{/ {printf "\t\"%s\": \"%s\",\n", k, v; done=1}' "$f" > "$f.tmp" && mv "$f.tmp" "$f"
	fi
}

# sublime_dir "Sublime Text" sublime-text  ->  the app's data directory
sublime_dir() {
	if [ "$(uname)" = Darwin ]; then
		echo "$HOME/Library/Application Support/$1"
	else
		echo "${XDG_CONFIG_HOME:-$HOME/.config}/$2"
	fi
}
