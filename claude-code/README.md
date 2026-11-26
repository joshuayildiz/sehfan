# sehfan-claude-code

Family warmth for Claude Code in the terminal.

    git clone https://github.com/joshuayildiz/sehfan-claude-code && ./sehfan-claude-code/install.sh

Or by hand: copy `themes/sehfan.json` to `~/.claude/themes/` and pick **Sehfan**
in `/theme` (or set `"theme": "custom:sehfan"` in `~/.claude/settings.json`).

The theme colors Claude Code's own text, borders, diffs and status colors. The
window background comes from your terminal, so pair it with a Sehfan terminal
theme such as [sehfan-ghostty](https://github.com/joshuayildiz/sehfan-ghostty).
The theme is based on `dark-ansi`, so code syntax highlighting uses your
terminal's 16 colors — Sehfan too, with a Sehfan terminal theme.

Diff backgrounds use terminal color slots 22 and 28 (added) and 52 and 88
(removed), because Claude Code limits an ANSI-based theme to the 256-color
palette there. sehfan-ghostty remaps those four slots to soft Sehfan tints; in
a terminal that doesn't, they are the standard dark green and dark red.

## Credits

The colors come from [Mountain](https://github.com/mountain-theme/Mountain), with
a nod to [mountaineer.vim](https://github.com/TheNiteCoder/mountaineer.vim). I
don't know the people behind either of them, I just liked the themes. See
[sehfan](https://github.com/joshuayildiz/sehfan) for the palette and every port.
