-- Zeta Quest: colorscheme del canal (rosa-violeta suave sobre Noche).
-- Transparencia la maneja craftzdog/config/transparency.lua.
vim.cmd("highlight clear")
if vim.fn.exists("syntax_on") == 1 then
	vim.cmd("syntax reset")
end
vim.o.background = "dark"
vim.o.termguicolors = true
vim.g.colors_name = "zeta-quest"

local c = {
	bg = "#120e2b",
	bg_dark = "#0e0b22",
	bg_hi = "#1e1a44",
	sel = "#2e2558",
	ink = "#0b0820",
	fg = "#e9e4fa",
	fg_dim = "#b9b3d9",
	comment = "#6b6890",
	line_nr = "#4a4670",
	rosa = "#f29ad8",
	rosa_claro = "#f9c6ea",
	lila = "#c27be0",
	lavanda = "#a99cff",
	verde = "#a6e36b",
	oro = "#f2cf5b",
	naranja = "#f7a27a",
	rojo = "#ff6b88",
	cian = "#6fd8f2",
}

local hl = function(group, spec)
	vim.api.nvim_set_hl(0, group, spec)
end

-- Editor
hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalNC", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = c.bg_hi })
hl("FloatBorder", { fg = c.lila, bg = c.bg_hi })
hl("FloatTitle", { fg = c.rosa, bg = c.bg_hi, bold = true })
hl("Cursor", { fg = c.bg, bg = c.rosa_claro })
hl("CursorLine", { bg = c.bg_hi })
hl("CursorColumn", { bg = c.bg_hi })
hl("ColorColumn", { bg = c.bg_hi })
hl("LineNr", { fg = c.line_nr })
hl("CursorLineNr", { fg = c.rosa, bold = true })
hl("SignColumn", { fg = c.line_nr, bg = c.bg })
hl("FoldColumn", { fg = c.line_nr, bg = c.bg })
hl("Folded", { fg = c.fg_dim, bg = c.bg_hi })
hl("VertSplit", { fg = c.sel })
hl("WinSeparator", { fg = c.sel })
hl("Visual", { bg = c.sel })
hl("Search", { fg = c.bg, bg = c.lila })
hl("IncSearch", { fg = c.bg, bg = c.rosa })
hl("CurSearch", { fg = c.bg, bg = c.rosa })
hl("Substitute", { fg = c.bg, bg = c.rojo })
hl("MatchParen", { fg = c.oro, bold = true, underline = true })
hl("Pmenu", { fg = c.fg, bg = c.bg_hi })
hl("PmenuSel", { fg = c.bg, bg = c.rosa })
hl("PmenuSbar", { bg = c.bg_hi })
hl("PmenuThumb", { bg = c.lila })
hl("StatusLine", { fg = c.fg_dim, bg = c.bg_hi })
hl("StatusLineNC", { fg = c.comment, bg = c.bg_dark })
hl("TabLine", { fg = c.comment, bg = c.bg_dark })
hl("TabLineSel", { fg = c.bg, bg = c.rosa, bold = true })
hl("TabLineFill", { bg = c.bg_dark })
hl("WinBar", { fg = c.fg_dim })
hl("WinBarNC", { fg = c.comment })
hl("NonText", { fg = c.line_nr })
hl("Whitespace", { fg = c.line_nr })
hl("EndOfBuffer", { fg = c.bg })
hl("SpecialKey", { fg = c.line_nr })
hl("Directory", { fg = c.lavanda })
hl("Title", { fg = c.rosa, bold = true })
hl("Question", { fg = c.cian })
hl("MoreMsg", { fg = c.verde })
hl("ModeMsg", { fg = c.rosa, bold = true })
hl("ErrorMsg", { fg = c.rojo })
hl("WarningMsg", { fg = c.oro })
hl("WildMenu", { fg = c.bg, bg = c.rosa })
hl("QuickFixLine", { bg = c.sel })
hl("SpellBad", { sp = c.rojo, undercurl = true })
hl("SpellCap", { sp = c.oro, undercurl = true })

-- Sintaxis
hl("Comment", { fg = c.comment, italic = true })
hl("Constant", { fg = c.oro })
hl("String", { fg = c.rosa_claro })
hl("Character", { fg = c.rosa_claro })
hl("Number", { fg = c.oro })
hl("Boolean", { fg = c.oro })
hl("Float", { fg = c.oro })
hl("Identifier", { fg = c.fg })
hl("Function", { fg = c.verde })
hl("Statement", { fg = c.rosa })
hl("Conditional", { fg = c.rosa })
hl("Repeat", { fg = c.rosa })
hl("Label", { fg = c.lila })
hl("Operator", { fg = c.cian })
hl("Keyword", { fg = c.rosa })
hl("Exception", { fg = c.rojo })
hl("PreProc", { fg = c.lila })
hl("Include", { fg = c.lila })
hl("Define", { fg = c.lila })
hl("Macro", { fg = c.lila })
hl("Type", { fg = c.lavanda })
hl("StorageClass", { fg = c.lila })
hl("Structure", { fg = c.lavanda })
hl("Typedef", { fg = c.lavanda })
hl("Special", { fg = c.cian })
hl("SpecialChar", { fg = c.naranja })
hl("Tag", { fg = c.rosa })
hl("Delimiter", { fg = c.fg_dim })
hl("SpecialComment", { fg = c.lila, italic = true })
hl("Underlined", { underline = true })
hl("Error", { fg = c.rojo })
hl("Todo", { fg = c.bg, bg = c.oro, bold = true })

-- Treesitter
hl("@variable", { fg = c.fg })
hl("@variable.builtin", { fg = c.lila, italic = true })
hl("@variable.parameter", { fg = c.naranja })
hl("@variable.member", { fg = c.fg_dim })
hl("@property", { fg = c.fg_dim })
hl("@constant.builtin", { fg = c.oro })
hl("@module", { fg = c.lavanda })
hl("@function.builtin", { fg = c.verde, italic = true })
hl("@function.method", { fg = c.verde })
hl("@constructor", { fg = c.lavanda })
hl("@keyword.function", { fg = c.rosa })
hl("@keyword.return", { fg = c.rosa, italic = true })
hl("@punctuation.bracket", { fg = c.fg_dim })
hl("@punctuation.delimiter", { fg = c.fg_dim })
hl("@tag", { fg = c.rosa })
hl("@tag.attribute", { fg = c.lila })
hl("@tag.delimiter", { fg = c.comment })
hl("@markup.heading", { fg = c.rosa, bold = true })
hl("@markup.link", { fg = c.cian, underline = true })
hl("@markup.raw", { fg = c.verde })
hl("@markup.strong", { bold = true })
hl("@markup.italic", { italic = true })
hl("@markup.list", { fg = c.lila })

-- LSP / diagnósticos (colores semánticos del canal)
hl("DiagnosticError", { fg = c.rojo })
hl("DiagnosticWarn", { fg = c.oro })
hl("DiagnosticInfo", { fg = c.cian })
hl("DiagnosticHint", { fg = c.lila })
hl("DiagnosticOk", { fg = c.verde })
hl("DiagnosticUnderlineError", { sp = c.rojo, undercurl = true })
hl("DiagnosticUnderlineWarn", { sp = c.oro, undercurl = true })
hl("DiagnosticUnderlineInfo", { sp = c.cian, undercurl = true })
hl("DiagnosticUnderlineHint", { sp = c.lila, undercurl = true })
hl("DiagnosticVirtualTextError", { fg = c.rojo, italic = true })
hl("DiagnosticVirtualTextWarn", { fg = c.oro, italic = true })
hl("DiagnosticVirtualTextInfo", { fg = c.cian, italic = true })
hl("DiagnosticVirtualTextHint", { fg = c.lila, italic = true })
hl("LspReferenceText", { bg = c.sel })
hl("LspReferenceRead", { bg = c.sel })
hl("LspReferenceWrite", { bg = c.sel })
hl("LspInlayHint", { fg = c.comment, italic = true })

-- Git / diff
hl("DiffAdd", { bg = "#1f3326" })
hl("DiffChange", { bg = "#2a2150" })
hl("DiffDelete", { bg = "#3a1a2c" })
hl("DiffText", { bg = "#4a2e6a" })
hl("Added", { fg = c.verde })
hl("Changed", { fg = c.lila })
hl("Removed", { fg = c.rojo })
hl("GitSignsAdd", { fg = c.verde })
hl("GitSignsChange", { fg = c.lila })
hl("GitSignsDelete", { fg = c.rojo })

-- Plugins comunes
hl("TelescopeBorder", { fg = c.lila })
hl("TelescopeSelection", { bg = c.sel })
hl("TelescopeMatching", { fg = c.rosa, bold = true })
hl("TelescopePromptPrefix", { fg = c.rosa })
hl("SnacksPickerMatch", { fg = c.rosa, bold = true })
hl("SnacksPickerBorder", { fg = c.lila })
hl("BlinkCmpMenu", { fg = c.fg, bg = c.bg_hi })
hl("BlinkCmpMenuSelection", { fg = c.bg, bg = c.rosa })
hl("BlinkCmpLabelMatch", { fg = c.rosa, bold = true })
hl("WhichKey", { fg = c.rosa })
hl("WhichKeyGroup", { fg = c.lavanda })
hl("WhichKeyDesc", { fg = c.fg })
hl("IblIndent", { fg = c.bg_hi })
hl("IblScope", { fg = c.sel })
hl("MiniStatuslineModeNormal", { fg = c.bg, bg = c.rosa, bold = true })
hl("MiniStatuslineModeInsert", { fg = c.bg, bg = c.verde, bold = true })
hl("MiniStatuslineModeVisual", { fg = c.bg, bg = c.lila, bold = true })
hl("MiniStatuslineModeReplace", { fg = c.bg, bg = c.rojo, bold = true })
hl("MiniStatuslineModeCommand", { fg = c.bg, bg = c.oro, bold = true })

-- Terminal integrada
local term = {
	c.bg_hi, c.rojo, c.verde, c.oro, c.lavanda, c.rosa, c.cian, c.fg_dim,
	c.comment, "#ff8aa2", "#c0f08c", "#ffe08a", "#c4baff", c.rosa_claro, "#9be6f7", c.fg,
}
for i, col in ipairs(term) do
	vim.g["terminal_color_" .. (i - 1)] = col
end
