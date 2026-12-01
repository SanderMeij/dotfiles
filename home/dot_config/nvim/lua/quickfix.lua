require("quicker").setup({})

require("nvim-next").setup({
	default_mappings = { repeat_style = "original" },
})

local quickfix = require("nvim-next.integrations").quickfix()
vim.keymap.set("n", "[q", quickfix.cprevious, { desc = "Previous quickfix item" })
vim.keymap.set("n", "]q", quickfix.cnext, { desc = "Next quickfix item" })
