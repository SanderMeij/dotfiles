local conform = require("conform")

conform.setup({
	formatters_by_ft = {
		css = { "prettier" },
		go = { "gofumpt", "gofmt", stop_after_first = true },
		html = { "prettier" },
		javascript = { "prettier" },
		javascriptreact = { "prettier" },
		json = { "prettier" },
		jsonc = { "prettier" },
		less = { "prettier" },
		lua = { "stylua", lsp_format = "fallback" },
		scss = { "prettier" },
		sql = { "prettier" }, -- Requires a SQL plugin in the project's Prettier config.
		svg = { "prettier" },
		templ = { "templ" },
		typescript = { "prettier" },
		typescriptreact = { "prettier" },
	},
})

vim.keymap.set("n", "<leader>f", function()
	conform.format({ async = true })
end, { desc = "Format buffer" })
