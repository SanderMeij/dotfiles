local c = require("colors")
local function hl(name, spec)
	vim.api.nvim_set_hl(0, name, spec)
end

vim.o.background = "dark"
vim.cmd.highlight("clear")
vim.g.colors_name = "sander"

local foregrounds = {
	blue = { "Conditional", "DiagnosticInfo", "Function", "MoreMsg", "MiniIconsBlue", "@function", "@variable" },
	cyan = { "DiagnosticHint", "Special", "MiniIconsCyan" },
	foreground = { "Identifier", "Statement" },
	gray6 = { "FloatBorder", "NonText" },
	gray8 = { "Comment", "SpecialComment" },
	green = { "Added", "Character", "DiagnosticOk", "ModeMsg", "String", "MiniIconsGreen" },
	grey = { "MiniIconsGrey" },
	magenta = { "Float", "Number", "MiniIconsAzure" },
	orange = { "Error", "MiniIconsOrange" },
	purple = { "Exception", "Include", "Keyword", "Label", "Repeat", "MiniIconsPurple" },
	red = { "Constant", "Define", "DiagnosticError", "ErrorMsg", "Macro", "PreCondit", "PreProc", "Removed", "Structure", "MiniIconsRed" },
	yellow = { "Boolean", "Changed", "Debug", "DiagnosticWarn", "Operator", "SpecialChar", "StorageClass", "Tag", "Todo", "Type", "Typedef", "WarningMsg", "MiniIconsYellow" },
}
for color, names in pairs(foregrounds) do
	for _, name in ipairs(names) do
		hl(name, { fg = c[color] })
	end
end

for _, color in ipairs({ "blue", "cyan", "green", "magenta", "orange", "red", "violet", "yellow" }) do
	local name = color:sub(1, 1):upper() .. color:sub(2)
	for _, shade in ipairs({ 50, 75 }) do
		hl(name .. shade, { fg = c[color .. "_" .. shade] })
	end
end

local groups = {
	Normal = { fg = c.foreground, bg = c.gray1 },
	MsgArea = { fg = c.foreground, bg = c.black },
	StatusLine = { fg = c.foreground, bg = c.gray0 },
	WinBar = { fg = c.foreground, bg = c.gray0 },
	WinBarNC = { fg = c.foreground, bg = c.black },
	LineNr = { fg = c.gray3, bg = c.gray0 },
	CurSearch = { fg = c.gray1, bg = c.primary },
	PmenuSel = { fg = c.gray1, bg = c.primary },
	Visual = { bg = c.gray3 },
	Search = { bg = c.gray6 },
	MatchParen = { bg = c.gray6 },
	IlluminatedWordRead = { bg = c.gray4 },
	IlluminatedWordText = { bg = c.gray4 },
	IlluminatedWordWrite = { bg = c.gray4 },
	Invisible = { fg = c.gray1 },
	Primary = { fg = c.primary },
	Secondary = { fg = c.secondary },
	NeogitDiffAddInline = { fg = c.green, bg = c.green_50 },
	NeogitDiffDeleteInline = { fg = c.red, bg = c.red_50 },
	["@attribute.phpdoc"] = { fg = c.red_75 },
	["@keyword.phpdoc"] = { fg = c.green_75 },
	["@type.phpdoc"] = { fg = c.yellow_75 },
}
for name, spec in pairs(groups) do
	hl(name, spec)
end

local links = {
	Background = "Normal",
	NormalFloat = "Normal",
	Pmenu = "NormalFloat",
	DiffAdded = "Added",
	DiffAdd = "Added",
	DiffChanged = "Changed",
	DiffText = "Changed",
	DiffRemoved = "Removed",
	DiffDelete = "Removed",
	["@variable.member.phpdoc"] = "Comment",
	["@variable.parameter.phpdoc"] = "Comment",
	["@variable.phpdoc"] = "Comment",
}
for name, target in pairs(links) do
	hl(name, { link = target })
end
