local M = {}

local defaults = {
  style = "dark",
  transparent = false,
  terminal_colors = true,
  styles = {
    comments = true,
    keywords = true,
    functions = true,
    variables = false,
  },
}

M.config = vim.deepcopy(defaults)

function M.setup(opts)
  M.config = vim.tbl_deep_extend("force", {}, defaults, opts or {})
end

local function normalize_style(style)
  if style == "light" or style == "dawn" or style == "verdant-dawn" then
    return "light"
  end

  return "dark"
end

local function set_terminal_colors(palette)
  local terminal = palette.terminal

  vim.g.terminal_color_0 = terminal.black
  vim.g.terminal_color_1 = terminal.red
  vim.g.terminal_color_2 = terminal.green
  vim.g.terminal_color_3 = terminal.yellow
  vim.g.terminal_color_4 = terminal.blue
  vim.g.terminal_color_5 = terminal.magenta
  vim.g.terminal_color_6 = terminal.cyan
  vim.g.terminal_color_7 = terminal.white
  vim.g.terminal_color_8 = terminal.bright_black
  vim.g.terminal_color_9 = terminal.bright_red
  vim.g.terminal_color_10 = terminal.bright_green
  vim.g.terminal_color_11 = terminal.bright_yellow
  vim.g.terminal_color_12 = terminal.bright_blue
  vim.g.terminal_color_13 = terminal.bright_magenta
  vim.g.terminal_color_14 = terminal.bright_cyan
  vim.g.terminal_color_15 = terminal.bright_white
end

function M.load(style)
  local variant = normalize_style(style or M.config.style)
  local palettes = require("emerald-grove.palette")
  local palette = variant == "light" and palettes.light or palettes.dark

  vim.cmd("highlight clear")

  vim.o.termguicolors = true

  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end

  vim.o.background = palette.background
  vim.g.colors_name = palette.name

  local groups = require("emerald-grove.groups").setup(palette, M.config)
  for group, highlights in pairs(groups) do
    vim.api.nvim_set_hl(0, group, highlights)
  end

  if M.config.terminal_colors then
    set_terminal_colors(palette)
  end
end

return M
