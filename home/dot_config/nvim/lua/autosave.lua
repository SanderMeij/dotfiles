require("auto-save").setup({
	condition = function(buf)
		return vim.bo[buf].buftype == "" and not vim.bo[buf].readonly
	end,
})

vim.api.nvim_create_autocmd("User", {
	group = vim.api.nvim_create_augroup("DotfilesAutosave", { clear = true }),
	pattern = "AutoSaveWritePre",
	callback = function(event)
		local buf = event.data and event.data.saved_buffer
		if not buf then return end

		local path = vim.api.nvim_buf_get_name(buf)
		if path == "" then
			local dir = vim.fn.stdpath("data") .. "/auto-save"
			vim.fn.mkdir(dir, "p", tonumber("700", 8))
			path = vim.fs.joinpath(dir, ("%d-%d-%d"):format(os.time(), vim.fn.getpid(), buf))
			vim.api.nvim_buf_set_name(buf, path)
			vim.notify("Autosaving unnamed buffer to " .. path)
		else
			local dir = vim.fs.dirname(path)
			if vim.fn.isdirectory(dir) == 0 then vim.fn.mkdir(dir, "p") end
		end
	end,
})
