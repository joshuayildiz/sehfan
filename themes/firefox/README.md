# sehfan for Firefox

Family warmth for Firefox. Recolors the browser UI (`userChrome.css`) and
Firefox's built-in pages (`userContent.css`). Written against Firefox 161.

`userContent.css` also recolors four websites:

- **github.com**: set GitHub's appearance to **Dark default** (Settings →
  Appearance) for it to apply cleanly.
- **lobste.rs**: works with whichever color scheme the site picks.
- **youtube.com**: applies to YouTube's dark appearance; in the video player
  only the red progress bar is recolored. YouTube scrambles its variable names, so this
  section is generated: run `python3 tools/gen-youtube.py` and reinstall if
  YouTube's original colors come back after one of its updates.
- **app.slack.com**: applies to Slack's dark appearance (Preferences →
  Appearance → Dark). The sidebar and top bar follow the theme chosen inside
  Slack, so also import the string from [../slack](../slack). Solid buttons
  and badges use the palette at half strength so Slack's light text stays
  readable on them. This section is generated too: run
  `python3 tools/gen-slack.py` and reinstall if Slack's original colors come
  back.

Turn off Dark Reader (or similar extensions) on these sites, or it will
repaint them with its own colors.

    ./install.sh firefox   (from the root of this repo)

Then restart Firefox. The script copies the stylesheets into your default
profile's `chrome/` folder and enables
`toolkit.legacyUserProfileCustomizations.stylesheets` through `user.js`.

## Credits

The colors come from [Mountain](https://github.com/mountain-theme/Mountain), with
a nod to [mountaineer.vim](https://github.com/TheNiteCoder/mountaineer.vim). I
don't know the people behind either of them, I just liked the themes. See
[the main README](../..) for the palette and every port.
