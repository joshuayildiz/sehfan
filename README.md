# sehfan-firefox

Family warmth for Firefox. Recolors the browser UI (`userChrome.css`) and
Firefox's built-in pages (`userContent.css`). Written against Firefox 161.

`userContent.css` also recolors github.com. Set GitHub's appearance to
**Dark default** (Settings → Appearance) for it to apply cleanly.

    git clone https://github.com/joshuayildiz/sehfan-firefox && ./sehfan-firefox/install.sh

Then restart Firefox. The script copies the stylesheets into your default
profile's `chrome/` folder and enables
`toolkit.legacyUserProfileCustomizations.stylesheets` through `user.js`.
