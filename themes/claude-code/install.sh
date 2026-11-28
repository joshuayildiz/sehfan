#!/bin/sh
# Installs the Sehfan theme for Claude Code (terminal) and selects it.
set -eu
cd "$(dirname "$0")"

install -Dm644 themes/sehfan.json "$HOME/.claude/themes/sehfan.json"

S="$HOME/.claude/settings.json"
[ -f "$S" ] || echo '{}' > "$S"
python3 - "$S" <<'PY'
import json, sys
path = sys.argv[1]
with open(path) as f:
    settings = json.load(f)
settings["theme"] = "custom:sehfan"
with open(path, "w") as f:
    json.dump(settings, f, indent=2)
    f.write("\n")
PY
echo "Installed. Restart Claude Code if this is the first custom theme on this machine."
