local M = {}

---@class LichenConfig
M.defaults = {
  style = "crisp",          -- "crisp" | "night" | "slate"
  transparent = false,      -- no editor background (lets your terminal show through)
  transparent_floats = false, -- also clear popup / float backgrounds
  dim_inactive = false,     -- darker background in unfocused windows
  terminal_colors = true,   -- set :terminal colors to match
  float_borders = true,     -- tint float borders instead of hiding them

  -- Any highlight attributes: italic, bold, underline, undercurl, etc.
  -- Set a group to {} to turn all styling off for it.
  styles = {
    comments  = { italic = true },
    keywords  = {},
    functions = {},         -- names you define
    variables = {},
    fields    = {},
    types     = {},
    strings   = {},
  },

  -- Change any palette color before highlights are built.
  ---@param colors table
  on_colors = function(colors) end,

  -- Change or add any highlight group.
  ---@param hl table<string, table>
  ---@param colors table
  on_highlights = function(hl, colors) end,
}

M.config = vim.deepcopy(M.defaults)

function M.setup(opts)
  opts = opts or {}
  M.config = vim.tbl_deep_extend("force", vim.deepcopy(M.defaults), opts)
  -- styles are replaced per group, so `comments = {}` really turns italics off
  for group, style in pairs(opts.styles or {}) do
    M.config.styles[group] = style
  end
end

--- The resolved palette for a style (after on_colors).
function M.colors(style)
  style = style or M.config.style
  local palettes = require("lichen.palettes")
  local p = palettes[style]
  if not p then
    vim.notify("lichen: unknown style '" .. tostring(style) .. "', using crisp", vim.log.levels.WARN)
    p = palettes.crisp
  end
  local c = vim.deepcopy(p)
  M.config.on_colors(c)
  return c
end

local function set_terminal_colors(c)
  local t = {
    c.bg_dark, c.error, c.keyword, c.warn, c.info, c.builtin, c.value, c.fg,
    c.line_nr, c.error, c.keyword, c.warn, c.info, c.builtin, c.value, c.def,
  }
  for i, col in ipairs(t) do
    vim.g["terminal_color_" .. (i - 1)] = col
  end
end

--- Load a style. Called by the files in colors/.
function M.load(style, name)
  style = style or M.config.style
  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  vim.o.termguicolors = true
  vim.o.background = "dark"
  vim.g.colors_name = name or ("lichen-" .. style)

  local c = M.colors(style)
  M.active_style = style
  local hl = require("lichen.groups").build(c, M.config)
  M.config.on_highlights(hl, c)

  for group, spec in pairs(hl) do
    vim.api.nvim_set_hl(0, group, spec)
  end

  if M.config.terminal_colors then
    set_terminal_colors(c)
  end
end

return M
