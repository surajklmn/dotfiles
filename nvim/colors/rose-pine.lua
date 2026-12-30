-- Local dark palette shared with the desktop. No plugin or network required.
vim.o.background = "dark"
vim.cmd("highlight clear")
vim.g.colors_name = "rose-pine"

local base, surface, overlay = "#191724", "#1f1d2e", "#26233a"
local low, med, high = "#21202e", "#403d52", "#524f67"
local muted, subtle, text = "#6e6a86", "#908caa", "#e0def4"
local love, gold, rose = "#eb6f92", "#f6c177", "#ebbcba"
local pine, foam, iris = "#31748f", "#9ccfd8", "#c4a7e7"

local function paint(groups, fg, bg, style)
    local attrs = vim.tbl_extend("force", { fg = fg, bg = bg }, style or {})
    for group in groups:gmatch("%S+") do
        vim.api.nvim_set_hl(0, group, attrs)
    end
end

local bold = { bold = true }
local italic = { italic = true }

paint("Normal NormalNC SignColumn", text, base)
paint("EndOfBuffer", base, base)
paint("Cursor TermCursor", base, text)
paint("CursorLine CursorColumn ColorColumn", nil, low)
paint("LineNr FoldColumn NonText Whitespace SpecialKey", muted)
paint("CursorLineNr", rose, low, bold)
paint("WinSeparator", med)
paint("Title Directory FloatTitle TelescopeTitle", rose, nil, bold)
paint("NormalFloat Pmenu WildMenu", text, surface)
paint("FloatBorder TelescopeBorder", muted, surface)
paint("PmenuSel Visual TelescopeSelection", text, med)
paint("PmenuSbar TabLineFill StatusLineNC", subtle, surface)
paint("PmenuThumb", nil, high)
paint("Folded StatusLine TabLine", subtle, overlay)
paint("TabLineSel MiniTablineCurrent", base, rose, bold)
paint("Search", text, high)
paint("CurSearch IncSearch", base, gold, bold)
paint("MatchParen", foam, med, bold)
paint("TelescopeMatching", gold, nil, bold)
paint("QuickFixLine LspReferenceText LspReferenceRead LspReferenceWrite", nil, med)
paint("Comment @comment", subtle, nil, italic)
paint("Constant Boolean Number Float @number @boolean", rose)
paint("String Character @string @character", gold)
paint("Identifier @variable @property @variable.member", text)
paint("@variable.parameter", iris, nil, italic)
paint("Function @function @function.method @constructor", foam)
paint("Statement Keyword Conditional Repeat Exception @keyword", iris)
paint("Type StorageClass Structure Typedef @type @module", foam, nil, italic)
paint("PreProc Include Define Macro @attribute", love)
paint("Operator Delimiter @operator @punctuation", subtle)
paint("Special Tag @string.escape @variable.builtin @constant.builtin @tag", rose)
paint("Todo", base, gold, bold)
paint("Error ErrorMsg GitSignsDelete Removed", love)
paint("WarningMsg GitSignsChange Changed", gold)
paint("MoreMsg Question GitSignsAdd Added", foam)
paint("DiffAdd", foam, "#20303a")
paint("DiffChange", iris, overlay)
paint("DiffDelete", love, "#382032")
paint("DiffText", gold, med)
paint("MiniStatuslineModeNormal", base, iris, bold)
paint("MiniStatuslineModeInsert", base, foam, bold)
paint("MiniStatuslineModeVisual", base, rose, bold)
paint("MiniStatuslineModeReplace", base, love, bold)
paint("MiniStatuslineModeCommand", base, gold, bold)
paint("MiniStatuslineDevinfo MiniStatuslineFileinfo", text, med)
paint("MiniStatuslineFilename MiniTablineVisible", text, overlay)
paint("MiniTablineHidden MiniStatuslineInactive", subtle, surface)

for severity, color in pairs({ Error = love, Warn = gold, Info = foam, Hint = iris, Ok = foam }) do
    paint("Diagnostic" .. severity, color)
    paint("DiagnosticVirtualText" .. severity, color, low)
    paint("DiagnosticUnderline" .. severity, nil, nil, { undercurl = true, sp = color })
end

local ansi = { overlay, love, pine, gold, foam, iris, rose, text }
for i, color in ipairs(ansi) do
    vim.g["terminal_color_" .. (i - 1)] = color
    vim.g["terminal_color_" .. (i + 7)] = i == 1 and muted or color
end
