vim.g.mapleader = " "
vim.g.maplocalleader = " "

require("options")
vim.cmd.colorscheme("sander")
require("plugins")
require("completion")
require("statusline")
require("keymaps")
require("navigation")
require("dev_tools")
require("language_servers")
require("formatting")
require("git_tools")
require("editing")
require("folding")
require("editor_ui")
require("quickfix")
require("autosave")
