return {
	icon = "deno",
	cmd = { "deno", "lsp" },
	filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
	root_dir = require("web_project").root_for("deno"),
}
