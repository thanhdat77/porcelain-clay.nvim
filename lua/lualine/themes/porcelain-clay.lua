local c = require("porcelain_clay.palette").get()

return {
  normal = {
    a = { fg = c.base, bg = c.accent, gui = "bold" },
    b = { fg = c.text, bg = c.overlay },
    c = { fg = c.subtext, bg = c.surface },
  },
  insert = {
    a = { fg = c.base, bg = c.green, gui = "bold" },
  },
  visual = {
    a = { fg = c.base, bg = c.magenta, gui = "bold" },
  },
  replace = {
    a = { fg = c.base, bg = c.red, gui = "bold" },
  },
  command = {
    a = { fg = c.base, bg = c.blue, gui = "bold" },
  },
  inactive = {
    a = { fg = c.muted, bg = c.surface },
    b = { fg = c.muted, bg = c.surface },
    c = { fg = c.muted, bg = c.surface },
  },
}
