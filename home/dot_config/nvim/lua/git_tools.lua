local colors = require("colors")
local neogit = require("neogit")
local diff = require("mini.diff")

neogit.setup({
	kind = "floating",
	popup = { kind = "floating" },
	commit_editor = { kind = "floating" },
	signs = { section = { "", "" }, item = { "", "" }, hunk = { "", "" } },
	highlight = vim.tbl_extend("force", colors, { md_purple = colors.primary }),
})

diff.setup({ options = { algorithm = "histogram" }, source = diff.gen_source.git() })

local overlay = {
	MiniDiffOverAdd = { bg = colors.green_25 },
	MiniDiffOverChange = { bg = colors.red_50 },
	MiniDiffOverChangeBuf = { bg = colors.green_50 },
	MiniDiffOverContext = { bg = colors.red_25 },
	MiniDiffOverContextBuf = { bg = colors.green_25 },
	MiniDiffOverDelete = { bg = colors.red_25 },
	MiniDiffSignAdd = { fg = colors.green },
	MiniDiffSignDelete = { fg = colors.red },
}
local function apply_diff_colors()
	for name, attrs in pairs(overlay) do
		vim.api.nvim_set_hl(0, name, attrs)
	end
end
apply_diff_colors()
vim.api.nvim_create_autocmd("ColorScheme", {
	group = vim.api.nvim_create_augroup("DotfilesDiffColors", { clear = true }),
	callback = apply_diff_colors,
})

local map = vim.keymap.set
map("n", "<leader>gg", "<cmd>Neogit<cr>", { desc = "Open Neogit" })
map("n", "<leader>d", function() diff.toggle_overlay() end, { desc = "Toggle diff overlay" })
map("n", "<leader>ga", "ghgh", { remap = true, desc = "Stage hunk" })
map("n", "<leader>gr", "gHgh", { remap = true, desc = "Reset hunk" })
map("n", "<leader>gq", function()
	local hunks = diff.export("qf", { scope = "all" })
	if #hunks == 0 then
		vim.notify("No changed hunks in open buffers")
		return
	end
	vim.fn.setqflist({}, " ", { title = "Changed hunks in open buffers", items = hunks })
	vim.cmd.cfirst()
end, { desc = "Send open buffers' hunks to quickfix" })
