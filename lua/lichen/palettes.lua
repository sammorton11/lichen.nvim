-- lichen palettes: one table per style.
-- Every style shares the same roles, so groups.lua never needs to know which one is active.

local M = {}

M.crisp = {
  bg        = "#111413", -- editor background
  bg_dark   = "#0c0f0e", -- statusline, inactive windows
  bg_float  = "#161a19", -- popups and floating windows
  cursor    = "#1d2221", -- cursor line
  visual    = "#2a3330", -- selection
  border    = "#2c3431",
  line_nr   = "#3d4542",
  line_nr_c = "#f5f5f5", -- current line number

  fg        = "#c8c8c8", -- plain text
  fg_dim    = "#7d8783",
  comment   = "#5d6a64",

  keyword   = "#8fb893", -- pub const fn return for switch defer
  value     = "#c2d3cc", -- strings, numbers, enum tags
  builtin   = "#8fb0a6", -- @import @exp
  def       = "#f7f7f7", -- names you define
  type      = "#dedede", -- Filter, f32, void
  field     = "#d5d5d5", -- right of the dot
  variable  = "#a6a6a6", -- left of the dot, params, locals
  operator  = "#969696", -- operators and punctuation

  error     = "#d9897b",
  warn      = "#d4bd80",
  info      = "#8fb3c9",
  hint      = "#8fb893",
}

M.night = {
  bg        = "#0d100f",
  bg_dark   = "#090b0a",
  bg_float  = "#121514",
  cursor    = "#161a19",
  visual    = "#232a28",
  border    = "#252c29",
  line_nr   = "#323936",
  line_nr_c = "#d6d6d6",

  fg        = "#b4b4b4",
  fg_dim    = "#6c7571",
  comment   = "#4c5551",

  keyword   = "#7d9a7f",
  value     = "#a9b6b1",
  builtin   = "#7f978f",
  def       = "#dcdcdc",
  type      = "#c4c4c4",
  field     = "#bbbbbb",
  variable  = "#969696",
  operator  = "#7f7f7f",

  error     = "#bf7d72",
  warn      = "#bba774",
  info      = "#7e9eb2",
  hint      = "#7d9a7f",
}

M.slate = {
  bg        = "#131619",
  bg_dark   = "#0e1113",
  bg_float  = "#181c20",
  cursor    = "#1d2125",
  visual    = "#2a3138",
  border    = "#2c333a",
  line_nr   = "#3c434a",
  line_nr_c = "#e8e8e8",

  fg        = "#c6c7ca",
  fg_dim    = "#79828a",
  comment   = "#58626b",

  keyword   = "#8aa6a0",
  value     = "#bcc6cc",
  builtin   = "#8ca0ae",
  def       = "#eeeeee",
  type      = "#d5d6d8",
  field     = "#cbcccf",
  variable  = "#a3a5a8",
  operator  = "#8e9094",

  error     = "#d48a80",
  warn      = "#cdb983",
  info      = "#8fb0ca",
  hint      = "#8aa6a0",
}

return M
