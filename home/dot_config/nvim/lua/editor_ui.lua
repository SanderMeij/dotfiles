require("dropbar").setup({
	bar = {
		sources = function()
			local sources = require("dropbar.sources")
			return { require("dropbar.utils").source.fallback({ sources.lsp, sources.treesitter }) }
		end,
	},
})

require("illuminate").configure({})

vim.api.nvim_create_autocmd("TextYankPost", {
	group = vim.api.nvim_create_augroup("DotfilesYankHighlight", { clear = true }),
	callback = function()
		vim.hl.on_yank({ higroup = "Visual", timeout = 40 })
	end,
})
