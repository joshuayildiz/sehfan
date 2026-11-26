# sehfan-firefox

Family warmth for Firefox. Recolors the browser UI (`userChrome.css`) and
Firefox's built-in pages (`userContent.css`). Written against Firefox 161.

`userContent.css` also recolors two websites:

- **github.com**: set GitHub's appearance to **Dark default** (Settings →
  Appearance) for it to apply cleanly.
- **lobste.rs**: works with whichever color scheme the site picks.

    git clone https://github.com/joshuayildiz/sehfan-firefox && ./sehfan-firefox/install.sh

Then restart Firefox. The script copies the stylesheets into your default
profile's `chrome/` folder and enables
`toolkit.legacyUserProfileCustomizations.stylesheets` through `user.js`.

## Credits

The colors come from [Mountain](https://github.com/mountain-theme/Mountain), with
a nod to [mountaineer.vim](https://github.com/TheNiteCoder/mountaineer.vim). I
don't know the people behind either of them, I just liked the themes. See
[sehfan](https://github.com/joshuayildiz/sehfan) for the palette and every port.
