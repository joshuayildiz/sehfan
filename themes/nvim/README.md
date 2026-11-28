# sehfan for Neovim

Family warmth for Neovim.

Run `./install.sh nvim` from the root of this repo. It copies the colorscheme
into `~/.config/nvim`; select it with `vim.cmd.colorscheme("sehfan")`.

With lazy.nvim you can instead point at this directory of a clone:

```lua
{ dir = "~/code/sehfan/themes/nvim", name = "sehfan.nvim", lazy = false, priority = 1000,
  config = function() vim.cmd.colorscheme("sehfan") end }
```

## Credits

The colors come from [Mountain](https://github.com/mountain-theme/Mountain), with
a nod to [mountaineer.vim](https://github.com/TheNiteCoder/mountaineer.vim). I
don't know the people behind either of them, I just liked the themes. See
[the main README](../..) for the palette and every port.
