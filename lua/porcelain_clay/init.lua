local M = {}

local function set_terminal_colors(c)
  vim.g.terminal_color_0 = c.text
  vim.g.terminal_color_1 = c.red
  vim.g.terminal_color_2 = c.green
  vim.g.terminal_color_3 = c.yellow
  vim.g.terminal_color_4 = c.blue
  vim.g.terminal_color_5 = c.magenta
  vim.g.terminal_color_6 = c.cyan
  vim.g.terminal_color_7 = c.subtext
  vim.g.terminal_color_8 = c.muted
  vim.g.terminal_color_9 = c.bright_red
  vim.g.terminal_color_10 = c.bright_green
  vim.g.terminal_color_11 = c.bright_yellow
  vim.g.terminal_color_12 = c.bright_blue
  vim.g.terminal_color_13 = c.bright_magenta
  vim.g.terminal_color_14 = c.bright_cyan
  vim.g.terminal_color_15 = c.text
end

function M.setup(opts)
  require("porcelain_clay.config").setup(opts)
end

function M.load(opts)
  local config = require("porcelain_clay.config").extend(opts)
  local colors = require("porcelain_clay.palette").get()

  if type(config.on_colors) == "function" then
    config.on_colors(colors)
  end

  if vim.g.colors_name then
    vim.cmd("hi clear")
  end
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.termguicolors = true
  vim.o.background = "light"
  vim.g.colors_name = "porcelain-clay"

  local highlights = require("porcelain_clay.groups").build(colors, config)
  if type(config.on_highlights) == "function" then
    config.on_highlights(highlights, colors)
  end

  for group, spec in pairs(highlights) do
    vim.api.nvim_set_hl(0, group, spec)
  end

  if config.terminal_colors then
    set_terminal_colors(colors)
  end
end

M.colorscheme = M.load

return M
