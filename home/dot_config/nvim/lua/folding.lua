local treesitter = require("nvim-treesitter")
local group = vim.api.nvim_create_augroup("DotfilesTreesitter", { clear = true })
local parsers = { "bash", "css", "go", "html", "javascript", "json", "python", "rust", "toml", "tsx", "typescript", "yaml" }

vim.treesitter.language.register("bash", "sh")
vim.treesitter.language.register("javascript", "javascriptreact")
vim.treesitter.language.register("json", "jsonc")
vim.treesitter.language.register("tsx", "typescriptreact")

local function start(buf)
	if vim.bo[buf].buftype == "" then
		pcall(vim.treesitter.start, buf)
	end
end

vim.api.nvim_create_autocmd("FileType", {
	group = group,
	callback = function(event) start(event.buf) end,
})

vim.api.nvim_create_autocmd("VimEnter", {
	group = group,
	once = true,
	callback = function()
		if #vim.api.nvim_list_uis() == 0 or vim.fn.executable("tree-sitter") ~= 1 then return end
		local missing = vim.tbl_filter(function(lang)
			return #vim.api.nvim_get_runtime_file("parser/" .. lang .. ".*", false) == 0
		end, parsers)
		if #missing == 0 then return end

		treesitter.install(missing, { max_jobs = 3, summary = true }):await(vim.schedule_wrap(function(err)
			if err then
				vim.notify("Tree-sitter installation failed: " .. tostring(err), vim.log.levels.WARN)
			end
			for _, buf in ipairs(vim.api.nvim_list_bufs()) do
				if vim.api.nvim_buf_is_loaded(buf) then
					local lang = vim.treesitter.language.get_lang(vim.bo[buf].filetype)
					if vim.tbl_contains(missing, lang) then start(buf) end
				end
			end
		end))
	end,
})

require("ufo").setup({
	close_fold_kinds_for_ft = { default = { "imports" } },
})
