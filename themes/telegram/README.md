# sehfan for Telegram Desktop

Family warmth for Telegram Desktop.

    ./install.sh telegram

from the root of this repo, which copies `sehfan.tdesktop-theme` to
`~/.local/share/sehfan/`. Telegram keeps its theme choice in its own data, so
the last step is by hand: drag the file into Saved Messages, click it, then
choose **Apply This Theme** and **Keep Changes**.

`colors.tdesktop-theme` is the same palette as plain text. Both are generated
by `tools/gen.py`, which remaps Telegram's built-in night theme onto the Sehfan
palette; see the top of that file for how to run it.

## Credits

The colors come from [Mountain](https://github.com/mountain-theme/Mountain), with
a nod to [mountaineer.vim](https://github.com/TheNiteCoder/mountaineer.vim). I
don't know the people behind either of them, I just liked the themes. See
[the main README](../..) for the palette and every port.
