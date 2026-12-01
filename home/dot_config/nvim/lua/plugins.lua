vim.pack.add({
	{ src = "https://github.com/nvim-lualine/lualine.nvim" },
	{ src = "https://github.com/nvim-mini/mini.icons" },
	{ src = "https://github.com/stevearc/conform.nvim" },
	{ src = "https://github.com/folke/snacks.nvim" },
	{ src = "https://github.com/stevearc/oil.nvim" },
	{ src = "https://github.com/saghen/blink.cmp", version = vim.version.range("^1") },
	{ src = "https://github.com/folke/lazydev.nvim" },
	{ src = "https://github.com/nvim-lua/plenary.nvim" },
	{ src = "https://github.com/NeogitOrg/neogit" },
	{ src = "https://github.com/nvim-mini/mini.diff" },
	{ src = "https://github.com/kylechui/nvim-surround" },
	{ src = "https://github.com/chrisgrieser/nvim-various-textobjs" },
	{ src = "https://github.com/0xAdk/full_visual_line.nvim" },
	{ src = "https://github.com/kevinhwang91/promise-async" },
	{ src = "https://github.com/kevinhwang91/nvim-ufo" },
	{ src = "https://github.com/nvim-treesitter/nvim-treesitter", version = "main" },
	{ src = "https://github.com/bekaboo/dropbar.nvim" },
	{ src = "https://github.com/RRethy/vim-illuminate" },
	{ src = "https://github.com/stevearc/quicker.nvim" },
	{ src = "https://github.com/ghostbuster91/nvim-next" },
})

require("mini.icons").setup({})
