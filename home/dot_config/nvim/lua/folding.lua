vim.api.nvim_create_autocmd("FileType", {
	group = vim.api.nvim_create_augroup("DotfilesTreesitter", { clear = true }),
	callback = function(event)
		if vim.bo[event.buf].buftype == "" then
			-- Use installed parsers only; fall back to regular syntax otherwise.
			pcall(vim.treesitter.start, event.buf)
		end
	end,
})

require("ufo").setup({
	close_fold_kinds_for_ft = { default = { "imports" } },
})
