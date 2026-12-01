local capabilities = require("blink.cmp").get_lsp_capabilities({
	textDocument = {
		foldingRange = { dynamicRegistration = false, lineFoldingOnly = true },
	},
})
vim.lsp.config("*", { capabilities = capabilities })

local servers = { "lua_ls", "gopls", "rust_analyzer", "ts_ls", "denols", "cssls", "jsonls" }
for _, name in ipairs(servers) do
	local cmd = vim.lsp.config[name].cmd
	if vim.fn.executable(cmd[1]) == 1 then
		vim.lsp.enable(name)
	end
end

vim.diagnostic.config({ virtual_text = true })

vim.api.nvim_create_autocmd("LspAttach", {
	group = vim.api.nvim_create_augroup("DotfilesLspKeymaps", { clear = true }),
	callback = function(event)
		local function map(keys, action, desc)
			vim.keymap.set("n", keys, action, { buffer = event.buf, desc = desc })
		end
		map("gd", vim.lsp.buf.definition, "Go to definition")
		map("gD", vim.lsp.buf.declaration, "Go to declaration")
		map("gr", function() require("snacks").picker.lsp_references() end, "Find references")
		map("gl", vim.diagnostic.open_float, "Show line diagnostics")
		map("<leader>la", vim.lsp.buf.code_action, "Code action")
		map("<leader>lr", vim.lsp.buf.rename, "Rename symbol")
	end,
})
