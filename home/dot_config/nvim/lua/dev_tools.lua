-- Keep system and fnm tools ahead of Mason's optional installs.
require("mason").setup({ PATH = "append" })

local elan_home = vim.env.ELAN_HOME or vim.fn.expand("~/.elan")
local elan_bin = vim.fs.joinpath(elan_home, "bin")
if vim.fn.isdirectory(elan_bin) == 1 then
	local path = vim.split(vim.env.PATH or "", ":", { plain = true, trimempty = true })
	if not vim.tbl_contains(path, elan_bin) then
		path[#path + 1] = elan_bin
		vim.env.PATH = table.concat(path, ":")
	end
end

vim.lsp.config("leanls", { icon = "lean" })
require("lean").setup({
	mappings = true,
	lsp = { enable = vim.fn.executable("lean") == 1 and vim.fn.executable("lake") == 1 },
})
