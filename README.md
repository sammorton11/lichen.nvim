# lichen.nvim

Sage on stone. A minimal dark colorscheme with three styles:

| Style   | Feel                                        |
| ------- | ------------------------------------------- |
| `crisp` | Sharp contrast, the main one                |
| `night` | Darker and softer for late sessions         |
| `slate` | Cool blue-gray background, sea-green sage   |

```vim
:colorscheme lichen-crisp
:colorscheme lichen-night
:colorscheme lichen-slate
:colorscheme lichen        " uses the style set in setup()
```

## Install (lazy.nvim)

From a local folder (before it's on GitHub):

```lua
{
  "YOUR_GITHUB_USERNAME/lichen.nvim",
  name = "lichen",
  lazy = false,
  priority = 1000,
  config = function()
    require("lichen").setup({})
    vim.cmd.colorscheme("lichen")
  end,
}
```

Once it's pushed to GitHub, swap `dir = ...` for `"yourname/lichen.nvim"`.

## Options

Everything below is the default. Only pass what you want to change.

```lua
require("lichen").setup({
  style = "crisp",            -- "crisp" | "night" | "slate"
  transparent = false,        -- no editor background
  transparent_floats = false, -- also clear popup backgrounds (needs transparent = true)
  dim_inactive = false,       -- darker background in unfocused windows
  terminal_colors = true,     -- match :terminal colors
  float_borders = true,       -- visible borders on floats

  -- Any highlight attributes: italic, bold, underline, undercurl...
  -- Set a group to {} to turn its styling off.
  styles = {
    comments  = { italic = true },
    keywords  = {},
    functions = {},   -- names you define
    variables = {},   -- left of the dot, params, locals
    fields    = {},   -- right of the dot
    types     = {},
    strings   = {},
  },

  on_colors = function(colors) end,         -- tweak the palette
  on_highlights = function(hl, colors) end, -- tweak any highlight group
})
```

### Examples

No italics at all, transparent background:

```lua
require("lichen").setup({
  transparent = true,
  styles = { comments = {} },
})
```

Italic keywords, bold function names:

```lua
styles = {
  keywords  = { italic = true },
  functions = { bold = true },
}
```

Change a color:

```lua
on_colors = function(c)
  c.keyword = "#9cc49f"
end,
```

Override a highlight group:

```lua
on_highlights = function(hl, c)
  hl.CursorLineNr = { fg = c.keyword, bold = true }
end,
```

## Lualine

```lua
require("lualine").setup({ options = { theme = "lichen" } })
```

## Palette roles

| Role       | What it colors                          |
| ---------- | --------------------------------------- |
| `keyword`  | pub, const, fn, return, for, defer      |
| `value`    | strings, numbers, enum tags             |
| `builtin`  | @import, @exp                           |
| `def`      | names you define                        |
| `type`     | Filter, f32, void                       |
| `field`    | right of the dot (`self.cutoff`)        |
| `variable` | left of the dot, params, locals         |
| `operator` | operators and punctuation               |
| `comment`  | comments                                |

Works with Treesitter, LSP semantic tokens (zls), diagnostics, gitsigns,
telescope, nvim-cmp, blink.cmp, which-key, neo-tree, oil and indent-blankline.
# lichen.nvim
# lichen.nvim
