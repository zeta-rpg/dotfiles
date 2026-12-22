-- Transparent backgrounds, plus a subtle cursor line and number column.
--
-- The base colours are taken from the active colorscheme before Normal is made
-- transparent, so this keeps working when the Omarchy theme changes. The
-- cursor keeps its own accent colour from ui.lua and stays visible on top.
local M = {}

local function to_hex(n)
  return string.format("#%06X", n)
end

local function to_rgb(hex)
  hex = hex:gsub("#", "")
  return tonumber(hex:sub(1, 2), 16), tonumber(hex:sub(3, 4), 16), tonumber(hex:sub(5, 6), 16)
end

-- Blend `fg` over `bg` with `alpha` in [0, 1].
local function blend(fg, bg, alpha)
  local fr, fg_g, fb = to_rgb(fg)
  local br, bg_g, bb = to_rgb(bg)
  local function mix(a, b)
    return math.floor(a * alpha + b * (1 - alpha) + 0.5)
  end
  return string.format("#%02X%02X%02X", mix(fr, br), mix(fg_g, bg_g), mix(fb, bb))
end

local function make_transparent(name)
  local ok, hl = pcall(vim.api.nvim_get_hl, 0, { name = name, link = false })
  if ok then
    hl.bg = nil
    vim.api.nvim_set_hl(0, name, hl)
  end
end

local groups = {
  -- transparent background
  "Normal",
  "NormalFloat",
  "FloatBorder",
  "Pmenu",
  "Terminal",
  "EndOfBuffer",
  "Folded",
  "StatusLine",
  "StatusLineNC",
  "NormalNC",
  "WhichKeyFloat",
  "TelescopeBorder",
  "TelescopeNormal",
  "TelescopePromptBorder",
  "TelescopePromptTitle",
  -- neotree
  "NeoTreeNormal",
  "NeoTreeNormalNC",
  "NeoTreeVertSplit",
  "NeoTreeWinSeparator",
  "NeoTreeEndOfBuffer",
  -- nvim-tree
  "NvimTreeNormal",
  "NvimTreeVertSplit",
  "NvimTreeEndOfBuffer",
  -- notify
  "NotifyINFOBody",
  "NotifyERRORBody",
  "NotifyWARNBody",
  "NotifyTRACEBody",
  "NotifyDEBUGBody",
  "NotifyINFOTitle",
  "NotifyERRORTitle",
  "NotifyWARNTitle",
  "NotifyTRACETitle",
  "NotifyDEBUGTitle",
  "NotifyINFOBorder",
  "NotifyERRORBorder",
  "NotifyWARNBorder",
  "NotifyTRACEBorder",
  "NotifyDEBUGBorder",
}

function M.apply()
  local normal = vim.api.nvim_get_hl(0, { name = "Normal", link = false })
  local light = vim.o.background == "light"
  local base_bg, base_fg

  if normal.bg then
    base_bg = to_hex(normal.bg)
    base_fg = normal.fg and to_hex(normal.fg) or (light and "#000000" or "#DEEEED")
    vim.g.omarchy_normal_bg = base_bg
    vim.g.omarchy_normal_fg = base_fg
  else
    -- Normal was already cleared by a previous run; reuse the captured base.
    base_bg = vim.g.omarchy_normal_bg or (light and "#FFFFFF" or "#0A0A0A")
    base_fg = vim.g.omarchy_normal_fg or (light and "#000000" or "#DEEEED")
  end

  local linenr = vim.api.nvim_get_hl(0, { name = "LineNr", link = false })
  local linenr_fg = linenr.fg and to_hex(linenr.fg) or blend(base_fg, base_bg, 0.45)
  local cursor = vim.api.nvim_get_hl(0, { name = "Cursor", link = false })
  local accent = cursor.bg and to_hex(cursor.bg) or "#FFAA88"

  local gutter_bg = blend(base_fg, base_bg, 0.15)
  local cursorline_bg = blend(base_fg, base_bg, 0.19)

  for _, name in ipairs(groups) do
    make_transparent(name)
  end

  -- Number/sign column: a slightly raised strip so it reads as a column.
  -- The line numbers are bold to make the gutter easier to read at a glance.
  vim.api.nvim_set_hl(0, "LineNr", { bg = gutter_bg, fg = linenr_fg, bold = true })
  vim.api.nvim_set_hl(0, "LineNrAbove", { link = "LineNr" })
  vim.api.nvim_set_hl(0, "LineNrBelow", { link = "LineNr" })
  vim.api.nvim_set_hl(0, "SignColumn", { bg = gutter_bg })
  vim.api.nvim_set_hl(0, "FoldColumn", { bg = gutter_bg })

  -- Current line: the text area and the gutter share the same background,
  -- while the cursor keeps its accent colour and remains clearly visible.
  vim.api.nvim_set_hl(0, "CursorLine", { bg = cursorline_bg })
  vim.api.nvim_set_hl(0, "CursorLineNr", { bg = cursorline_bg, fg = accent, bold = true })
  vim.api.nvim_set_hl(0, "CursorLineSign", { bg = cursorline_bg })
  vim.api.nvim_set_hl(0, "CursorLineFold", { bg = cursorline_bg })

  -- The file tree marks its selection with the line alone.
  vim.api.nvim_set_hl(0, "NeoTreeCursorLine", { bg = cursorline_bg })
end

return M
