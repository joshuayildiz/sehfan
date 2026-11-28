# sehfan for Alacritty

Family warmth for Alacritty.

    ./install.sh alacritty

from the root of this repo. Open a new Alacritty window afterwards. The script
removes any `[colors]` tables from your `alacritty.toml`, since they would
override the theme.

Or by hand: copy `sehfan.toml` to `~/.config/alacritty/` and add this to
`~/.config/alacritty/alacritty.toml`:

    [general]
    import = ["~/.config/alacritty/sehfan.toml"]

## Credits

The colors come from [Mountain](https://github.com/mountain-theme/Mountain), with
a nod to [mountaineer.vim](https://github.com/TheNiteCoder/mountaineer.vim). I
don't know the people behind either of them, I just liked the themes. See
[the main README](../..) for the palette and every port.
