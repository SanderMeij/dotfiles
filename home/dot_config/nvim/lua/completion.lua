local icons = require("mini.icons")
icons.mock_nvim_web_devicons()
require("lazydev").setup({})

require("blink.cmp").setup({
	keymap = {
		preset = "default",
		["<C-f>"] = { "select_and_accept" },
		["<C-k>"] = { "hide" },
		["<C-h>"] = { "show_signature", "hide_signature", "fallback" },
	},
	appearance = { nerd_font_variant = "mono" },
	completion = {
		list = { selection = { preselect = true, auto_insert = false } },
		documentation = {
			auto_show = true,
			auto_show_delay_ms = 1000,
			window = { border = "rounded", scrollbar = false },
		},
		menu = {
			auto_show = false,
			border = "rounded",
			scrollbar = false,
			direction_priority = { "n", "s" },
			draw = {
				gap = 1,
				components = {
					kind_icon = {
						ellipsis = false,
						text = function(ctx)
							local icon = icons.get("lsp", ctx.kind)
							return icon
						end,
						highlight = function(ctx)
							local _, hl = icons.get("lsp", ctx.kind)
							return hl
						end,
					},
				},
			},
		},
		ghost_text = { enabled = true, show_with_menu = true },
	},
	sources = {
		default = { "lsp", "lazydev", "path", "snippets", "buffer" },
		providers = {
			lazydev = { name = "LazyDev", module = "lazydev.integrations.blink", score_offset = 100 },
		},
	},
	-- Keep completion usable without downloading a separate native binary.
	fuzzy = { implementation = "lua", sorts = { "score", "sort_text" } },
	signature = { enabled = true },
	cmdline = {
		enabled = true,
		keymap = { ["<C-l>"] = { "select_and_accept" } },
		completion = { menu = { auto_show = true } },
	},
})
