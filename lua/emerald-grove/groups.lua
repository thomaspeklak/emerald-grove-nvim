local M = {}

local function style(enabled, attrs)
  return enabled and attrs or {}
end

function M.setup(palette, config)
  local bg = config.transparent and "NONE" or palette.bg
  local bg_sidebar = config.transparent and "NONE" or palette.bg_sidebar
  local bg_status = config.transparent and "NONE" or palette.bg_status
  local styles = config.styles or {}

  local comment_style = style(styles.comments ~= false, { italic = true })
  local keyword_style = style(styles.keywords ~= false, { italic = true })
  local function_style = style(styles.functions ~= false, { italic = true })
  local variable_style = style(styles.variables == true, { italic = true })

  return {
    -- Editor basics
    Normal = { fg = palette.fg, bg = bg },
    NormalNC = { fg = palette.fg, bg = bg },
    NormalFloat = { fg = palette.fg, bg = config.transparent and "NONE" or palette.bg_float },
    FloatBorder = { fg = palette.border_bright, bg = config.transparent and "NONE" or palette.bg_float },
    FloatTitle = { fg = palette.fg_bright, bg = config.transparent and "NONE" or palette.bg_float, bold = true },
    Cursor = { fg = palette.bg, bg = palette.cursor },
    CursorLine = { bg = config.transparent and "NONE" or palette.bg_highlight },
    CursorColumn = { bg = config.transparent and "NONE" or palette.bg_highlight },
    ColorColumn = { bg = config.transparent and "NONE" or palette.bg_alt },
    LineNr = { fg = palette.line_nr, bg = config.transparent and "NONE" or palette.bg },
    CursorLineNr = { fg = palette.line_nr_active, bg = config.transparent and "NONE" or palette.bg_highlight, bold = true },
    SignColumn = { fg = palette.fg_muted, bg = config.transparent and "NONE" or palette.bg },
    FoldColumn = { fg = palette.fg_muted, bg = config.transparent and "NONE" or palette.bg },
    Folded = { fg = palette.fg_muted, bg = config.transparent and "NONE" or palette.bg_alt, italic = true },
    WinSeparator = { fg = palette.border, bg = config.transparent and "NONE" or palette.bg },
    VertSplit = { link = "WinSeparator" },
    Visual = { bg = palette.bg_visual },
    VisualNOS = { bg = palette.bg_visual },
    Search = { fg = palette.fg_bright, bg = palette.bg_search },
    IncSearch = { fg = palette.bg, bg = palette.yellow },
    CurSearch = { fg = palette.bg, bg = palette.yellow, bold = true },
    MatchParen = { fg = palette.fg_bright, bg = palette.bg_search, bold = true },
    NonText = { fg = palette.fg_dim },
    EndOfBuffer = { fg = palette.bg },
    SpecialKey = { fg = palette.fg_muted },
    Whitespace = { fg = palette.fg_dim },
    Conceal = { fg = palette.fg_muted },
    Directory = { fg = palette.teal, bold = true },
    Title = { fg = palette.green_soft, bold = true },

    -- Messages
    ErrorMsg = { fg = palette.error, bold = true },
    WarningMsg = { fg = palette.warning, bold = true },
    MoreMsg = { fg = palette.green },
    Question = { fg = palette.teal },
    ModeMsg = { fg = palette.fg_bright, bold = true },

    -- Menus
    Pmenu = { fg = palette.fg, bg = config.transparent and "NONE" or palette.bg_float },
    PmenuSel = { fg = palette.fg_bright, bg = palette.bg_selection },
    PmenuSbar = { bg = palette.bg_alt },
    PmenuThumb = { bg = palette.fg_muted },
    WildMenu = { fg = palette.fg_bright, bg = palette.bg_selection },

    -- Bars and tabs
    StatusLine = { fg = palette.fg_sidebar, bg = bg_status },
    StatusLineNC = { fg = palette.fg_muted, bg = bg_status },
    TabLine = { fg = palette.fg_sidebar, bg = bg_sidebar },
    TabLineSel = { fg = palette.fg_bright, bg = palette.bg_highlight, bold = true },
    TabLineFill = { bg = bg_sidebar },

    -- Vim syntax groups
    Comment = vim.tbl_extend("force", { fg = palette.comment }, comment_style),
    Constant = { fg = palette.blue },
    String = { fg = palette.background == "light" and palette.green_soft or "#ecc48d" },
    Character = { fg = palette.background == "light" and palette.orange or "#ecc48d" },
    Number = { fg = palette.background == "light" and palette.pink or palette.orange },
    Boolean = { fg = palette.blue },
    Float = { fg = palette.background == "light" and palette.pink or palette.orange },
    Identifier = vim.tbl_extend("force", { fg = palette.green_soft }, variable_style),
    Function = vim.tbl_extend("force", { fg = palette.purple }, function_style),
    Statement = vim.tbl_extend("force", { fg = palette.purple }, keyword_style),
    Conditional = vim.tbl_extend("force", { fg = palette.purple }, keyword_style),
    Repeat = vim.tbl_extend("force", { fg = palette.purple }, keyword_style),
    Label = { fg = palette.purple },
    Operator = { fg = palette.purple },
    Keyword = vim.tbl_extend("force", { fg = palette.purple }, keyword_style),
    Exception = vim.tbl_extend("force", { fg = palette.purple }, keyword_style),
    PreProc = { fg = palette.teal },
    Include = { fg = palette.purple },
    Define = { fg = palette.purple },
    Macro = { fg = palette.teal },
    PreCondit = { fg = palette.teal },
    Type = { fg = palette.background == "light" and palette.fg_bright or palette.gold },
    StorageClass = { fg = palette.purple },
    Structure = { fg = palette.background == "light" and palette.fg_bright or palette.gold },
    Typedef = { fg = palette.background == "light" and palette.fg_bright or palette.gold },
    Special = { fg = palette.teal },
    SpecialChar = { fg = palette.orange },
    Tag = { fg = palette.purple },
    Delimiter = { fg = palette.fg },
    SpecialComment = { fg = palette.comment, italic = true, bold = true },
    Debug = { fg = palette.red },
    Underlined = { fg = palette.teal, underline = true },
    Ignore = { fg = palette.fg_dim },
    Error = { fg = palette.error, bold = true },
    Todo = { fg = palette.yellow, bg = config.transparent and "NONE" or palette.bg_alt, bold = true },

    -- Diagnostics
    DiagnosticError = { fg = palette.error },
    DiagnosticWarn = { fg = palette.warning },
    DiagnosticInfo = { fg = palette.info },
    DiagnosticHint = { fg = palette.hint },
    DiagnosticOk = { fg = palette.green },
    DiagnosticUnderlineError = { sp = palette.error, undercurl = true },
    DiagnosticUnderlineWarn = { sp = palette.warning, undercurl = true },
    DiagnosticUnderlineInfo = { sp = palette.info, undercurl = true },
    DiagnosticUnderlineHint = { sp = palette.hint, undercurl = true },
    DiagnosticVirtualTextError = { fg = palette.error, bg = config.transparent and "NONE" or palette.bg_alt },
    DiagnosticVirtualTextWarn = { fg = palette.warning, bg = config.transparent and "NONE" or palette.bg_alt },
    DiagnosticVirtualTextInfo = { fg = palette.info, bg = config.transparent and "NONE" or palette.bg_alt },
    DiagnosticVirtualTextHint = { fg = palette.hint, bg = config.transparent and "NONE" or palette.bg_alt },

    -- Diff
    DiffAdd = { fg = palette.diff_add, bg = config.transparent and "NONE" or palette.bg_alt },
    DiffChange = { fg = palette.diff_change, bg = config.transparent and "NONE" or palette.bg_alt },
    DiffDelete = { fg = palette.diff_delete, bg = config.transparent and "NONE" or palette.bg_alt },
    DiffText = { fg = palette.diff_text, bg = palette.bg_selection, bold = true },
    Added = { fg = palette.diff_add },
    Changed = { fg = palette.diff_change },
    Removed = { fg = palette.diff_delete },

    -- LSP references and inlay hints
    LspReferenceText = { bg = palette.bg_selection },
    LspReferenceRead = { bg = palette.bg_selection },
    LspReferenceWrite = { bg = palette.bg_selection },
    LspInlayHint = { fg = palette.fg_muted, bg = config.transparent and "NONE" or palette.bg_alt },

    -- Tree-sitter captures
    ["@comment"] = { link = "Comment" },
    ["@punctuation"] = { fg = palette.fg },
    ["@punctuation.bracket"] = { fg = palette.fg },
    ["@punctuation.delimiter"] = { fg = palette.fg },
    ["@punctuation.special"] = { fg = palette.teal },
    ["@string"] = { link = "String" },
    ["@string.documentation"] = { link = "String" },
    ["@string.escape"] = { fg = palette.teal },
    ["@character"] = { link = "Character" },
    ["@number"] = { link = "Number" },
    ["@boolean"] = { link = "Boolean" },
    ["@float"] = { link = "Float" },
    ["@constant"] = { link = "Constant" },
    ["@constant.builtin"] = { fg = palette.blue },
    ["@constant.macro"] = { fg = palette.teal },
    ["@variable"] = { link = "Identifier" },
    ["@variable.builtin"] = { fg = palette.blue, italic = true },
    ["@variable.parameter"] = { fg = palette.green_soft },
    ["@variable.member"] = { fg = palette.green_soft },
    ["@module"] = { fg = palette.teal },
    ["@label"] = { fg = palette.purple },
    ["@function"] = { link = "Function" },
    ["@function.call"] = { link = "Function" },
    ["@function.builtin"] = { fg = palette.teal },
    ["@function.macro"] = { fg = palette.teal },
    ["@constructor"] = { fg = palette.background == "light" and palette.fg_bright or palette.gold },
    ["@method"] = { link = "Function" },
    ["@method.call"] = { link = "Function" },
    ["@keyword"] = { link = "Keyword" },
    ["@keyword.function"] = { link = "Keyword" },
    ["@keyword.operator"] = { fg = palette.purple },
    ["@keyword.return"] = { link = "Keyword" },
    ["@conditional"] = { link = "Conditional" },
    ["@repeat"] = { link = "Repeat" },
    ["@operator"] = { link = "Operator" },
    ["@type"] = { link = "Type" },
    ["@type.builtin"] = { fg = palette.background == "light" and palette.fg_bright or palette.gold },
    ["@type.definition"] = { link = "Typedef" },
    ["@attribute"] = { fg = palette.green_soft, italic = true },
    ["@property"] = { fg = palette.green_soft },
    ["@field"] = { fg = palette.green_soft },
    ["@tag"] = { fg = palette.purple },
    ["@tag.attribute"] = { fg = palette.green_soft, italic = true },
    ["@tag.delimiter"] = { fg = palette.fg },
    ["@markup.heading"] = { fg = palette.green_soft, bold = true },
    ["@markup.strong"] = { bold = true },
    ["@markup.italic"] = { italic = true },
    ["@markup.link"] = { fg = palette.teal, underline = true },
    ["@markup.link.url"] = { fg = palette.blue, underline = true },
    ["@markup.raw"] = { fg = palette.yellow },
    ["@markup.quote"] = { fg = palette.comment, italic = true },
    ["@diff.plus"] = { fg = palette.diff_add },
    ["@diff.minus"] = { fg = palette.diff_delete },
    ["@diff.delta"] = { fg = palette.diff_change },

    -- Common plugin groups
    GitSignsAdd = { fg = palette.diff_add },
    GitSignsChange = { fg = palette.diff_change },
    GitSignsDelete = { fg = palette.diff_delete },
    GitSignsAddNr = { fg = palette.diff_add },
    GitSignsChangeNr = { fg = palette.diff_change },
    GitSignsDeleteNr = { fg = palette.diff_delete },

    FzfLuaNormal = { fg = palette.fg, bg = config.transparent and "NONE" or palette.bg_float },
    FzfLuaBorder = { fg = palette.border_bright, bg = config.transparent and "NONE" or palette.bg_float },
    FzfLuaCursor = { bg = palette.bg_selection },
    FzfLuaSelection = { fg = palette.fg_bright, bg = palette.bg_selection },
    FzfLuaMatch = { fg = palette.yellow, bold = true },
    FzfLuaTitle = { fg = palette.green_soft, bold = true },

    WhichKey = { fg = palette.purple },
    WhichKeyGroup = { fg = palette.teal },
    WhichKeyDesc = { fg = palette.fg },
    WhichKeySeparator = { fg = palette.fg_muted },
    WhichKeyFloat = { bg = config.transparent and "NONE" or palette.bg_float },

    LazyNormal = { fg = palette.fg, bg = config.transparent and "NONE" or palette.bg_float },
    MasonNormal = { fg = palette.fg, bg = config.transparent and "NONE" or palette.bg_float },
  }
end

return M
