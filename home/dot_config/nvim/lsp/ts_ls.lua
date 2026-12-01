return {
	icon = "typescript",
	cmd = { "typescript-language-server", "--stdio" },
	filetypes = { "javascript", "javascriptreact", "typescript", "typescriptreact" },
	root_dir = require("web_project").root_for("ts"),
}
