# sehfan for KDE Plasma

Family warmth for a KDE Plasma 6 desktop: Qt apps, panels and Breeze window
decorations. GTK apps follow through Plasma's Breeze GTK color sync.

    ./install.sh kde

from the root of this repo. It installs `Sehfan.colors`, applies it, sets the
accent color to rose and switches window decorations to Breeze, which follows
the color scheme.

Or by hand: copy `Sehfan.colors` to `~/.local/share/color-schemes/` and pick
**Sehfan** under System Settings → Colors & Themes → Colors.

The rest of the desktop has its own ports: [konsole](../konsole),
[alacritty](../alacritty), [btop](../btop), [wallpaper](../wallpaper).

## Monitor backlight

For an RGB backlight, use **R 100, G 25, B 30** (0–100 scale) and dim it with the
backlight's own brightness setting. The palette's rose (`#ac8a8c`, about 67/54/55)
is too muted for LEDs and comes out near-white, so this is a deliberately
saturated stand-in that reads as the same rose.

## Credits

The colors come from [Mountain](https://github.com/mountain-theme/Mountain), with
a nod to [mountaineer.vim](https://github.com/TheNiteCoder/mountaineer.vim). I
don't know the people behind either of them, I just liked the themes. See
[the main README](../..) for the palette and every port.
