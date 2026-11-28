# sehfan

Family warmth for your editor, browser and desktop. Every sehfan port lives in
this repo, one directory each under [themes](themes).

## Install

    git clone https://github.com/joshuayildiz/sehfan && ./sehfan/install.sh

The script lists the ports and asks which to install. Nothing is selected by
default: type the numbers you want, or `a` for all. To skip the prompt, name the
ports: `./install.sh ghostty zed`, or `./install.sh all`.

## Ports

| Target | Directory |
|---|---|
| Neovim | [nvim](themes/nvim) |
| VS Code | [vscode](themes/vscode) |
| Zed | [zed](themes/zed) |
| Sublime Text | [sublime-text](themes/sublime-text) |
| Sublime Merge | [sublime-merge](themes/sublime-merge) |
| Claude Code (terminal) | [claude-code](themes/claude-code) |
| Ghostty | [ghostty](themes/ghostty) |
| Firefox (browser UI, built-in pages, github.com, lobste.rs, youtube.com, app.slack.com) | [firefox](themes/firefox) |
| Telegram Desktop | [telegram](themes/telegram) |
| Slack (sidebar theme; the rest of the web app is in the Firefox port) | [slack](themes/slack) |
| KDE Plasma 6 (Qt apps, panels, Breeze window decorations, GTK apps through Plasma's color sync) | [kde](themes/kde) |
| Konsole | [konsole](themes/konsole) |
| Alacritty | [alacritty](themes/alacritty) |
| btop | [btop](themes/btop) |
| Wallpaper (2560×1440, SVG source included) | [wallpaper](themes/wallpaper) |

## Palette

| Role | Hex |
|---|---|
| Background | `#0f0f0f` |
| Background, alternate | `#191919` |
| Highlight / border | `#262626` |
| Comments, line numbers | `#767676` |
| Dim surfaces (hover, scrollbars) | `#4c4c4c` |
| Foreground (warm off-white) | `#d9d2ce` |
| Foreground, dim | `#c5beba` |
| Rose (accent) | `#ac8a8c` |
| Orange | `#c6a679` |
| Yellow | `#aca98a` |
| Green | `#8aac8b` |
| Cyan | `#8aabac` |
| Blue | `#8f8aac` |
| Magenta | `#ac8aac` |

## Credits

sehfan's colors come from [Mountain](https://github.com/mountain-theme/Mountain)
(its Fuji palette), and it also owes a nod to
[mountaineer.vim](https://github.com/TheNiteCoder/mountaineer.vim). I don't know
the people behind either of them, I just liked the themes. Both are MIT licensed.

What sehfan changes: a warmer, softer foreground (`#d9d2ce`), a more readable
comment grey (`#767676`), and its own syntax color mapping.

## License

MIT
