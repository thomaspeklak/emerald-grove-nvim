# Emerald Grove.nvim 🌲

A Neovim colorscheme based on the VS Code theme
[Emerald Grove](https://github.com/thomaspeklak/emerald-grove-vscode-theme),
including the light `Verdant Dawn` variant.

This repo currently provides two colorschemes:

- `emerald-grove` — dark forest theme
- `verdant-dawn` — light daytime theme

## Install with lazy.nvim

Published plugin form, once this repo is pushed:

```lua
{
  "thomaspeklak/emerald-grove-nvim",
  lazy = false,
  priority = 1000,
  config = function()
    require("emerald-grove").setup({
      transparent = false,
    })
    vim.cmd.colorscheme(vim.o.background == "light" and "verdant-dawn" or "emerald-grove")
  end,
}
```

Local development install:

```lua
{
  dir = "/home/tom/code/emerald-grove-nvim",
  name = "emerald-grove",
  lazy = false,
  priority = 1000,
  config = function()
    require("emerald-grove").setup({
      transparent = false,
    })
    vim.cmd.colorscheme(vim.o.background == "light" and "verdant-dawn" or "emerald-grove")
  end,
}
```

## Manual usage

```vim
colorscheme emerald-grove
" or
colorscheme verdant-dawn
```

With Lua setup options:

```lua
require("emerald-grove").setup({
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = true,
    keywords = true,
    functions = true,
    variables = false,
  },
})

require("emerald-grove").load("dark") -- or "light"
```

## Design source

The initial palette is derived from:

- `themes/Emerald Grove-color-theme.json`
- `themes/Verdant Dawn-color-theme.json`

from the VS Code theme repository:
https://github.com/thomaspeklak/emerald-grove-vscode-theme

The Neovim highlight groups are hand-mapped from the VS Code editor, token,
terminal, diff, and diagnostic colors rather than mechanically converted.
