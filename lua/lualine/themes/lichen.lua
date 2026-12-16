-- lualine theme: require("lualine").setup({ options = { theme = "lichen" } })
local lichen = require("lichen")
local c = lichen.colors(lichen.active_style)
local bg = lichen.config.transparent and "NONE" or c.bg_dark

local function mode(accent)
  return {
    a = { fg = c.bg, bg = accent, gui = "bold" },
    b = { fg = c.fg, bg = c.cursor },
    c = { fg = c.fg_dim, bg = bg },
  }
end

return {
  normal = mode(c.keyword),
  insert = mode(c.def),
  visual = mode(c.value),
  replace = mode(c.error),
  command = mode(c.warn),
  terminal = mode(c.info),
  inactive = {
    a = { fg = c.fg_dim, bg = bg },
    b = { fg = c.fg_dim, bg = bg },
    c = { fg = c.comment, bg = bg },
  },
}
