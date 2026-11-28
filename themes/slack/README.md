# sehfan for Slack

Family warmth for Slack.

    ./install.sh slack

from the root of this repo, which prints the theme and copies it to the
clipboard when it can. Slack keeps themes in your account, so the last step is
by hand: open **Preferences > Appearance**, set the color mode to **Dark**,
then under **Custom theme** choose **Import theme** and paste:

    #0F0F0F,#262626,#8AAC8B,#AC8A8C

| Slack setting | Color |
|---|---|
| System navigation | `#0f0f0f` background |
| Selected items | `#262626` highlight |
| Presence indication | `#8aac8b` green |
| Notifications | `#ac8a8c` rose |

Slack only themes the sidebars and top bar. The message area is Slack's own
dark grey, which the desktop app cannot change. In Firefox, the
[Firefox port](../firefox) recolors the rest of app.slack.com. Turn **Window
gradient** off to keep the sidebar flat.

## Credits

The colors come from [Mountain](https://github.com/mountain-theme/Mountain), with
a nod to [mountaineer.vim](https://github.com/TheNiteCoder/mountaineer.vim). I
don't know the people behind either of them, I just liked the themes. See
[the main README](../..) for the palette and every port.
