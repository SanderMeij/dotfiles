local snacks = require("snacks")
local ranking = require("file_ranking")
local use_rander = ranking.setup()

local function switch_to(source)
	return function(picker)
		local query = picker.input:get()
		local opts = { cwd = picker:cwd(), hidden = picker.opts.hidden, ignored = picker.opts.ignored }
		opts[source == "files" and "pattern" or "search"] = query
		picker:close()
		snacks.picker.pick(source, opts)
	end
end

local indent_colors = {
	"Invisible", "Green50", "Cyan50", "Blue50", "Violet50", "Magenta50", "Red50", "Orange50", "Yellow50",
	"Orange50", "Red50", "Magenta50", "Violet50", "Blue50", "Cyan50", "Green50",
}

snacks.setup({
	bigfile = { enabled = true },
	indent = {
		enabled = true,
		indent = { char = "┆", hl = indent_colors },
		scope = { hl = indent_colors },
	},
	notifier = { enabled = true },
	picker = {
		enabled = true,
		sources = {
			files = {
				hidden = true,
				exclude = { ".jj", ".lake" },
				layout = { preset = "dropdown", preview = false },
				finder = use_rander and ranking.finder or nil,
				matcher = { frecency = not use_rander, sort_empty = true },
				sort = use_rander and { fields = { "idx" } } or nil,
				win = { input = { keys = { ["<C-Space>"] = { switch_to("grep"), mode = { "i", "n" } } } } },
			},
			grep = {
				hidden = true,
				win = { input = { keys = { ["<C-Space>"] = { switch_to("files"), mode = { "i", "n" } } } } },
			},
		},
		win = {
			input = {
				keys = {
					["<C-h>"] = { "toggle_hidden", mode = { "i", "n" } },
					["<Tab>"] = { "toggle_ignored", mode = { "i", "n" } },
					["<C-j>"] = { { "list_top", "confirm" }, mode = { "i", "n" } },
					["<C-k>"] = { { "list_top", "list_down", "confirm" }, mode = { "i", "n" } },
					["<C-l>"] = { { "list_top", "list_down", "list_down", "confirm" }, mode = { "i", "n" } },
				},
			},
		},
	},
})

local oil = require("oil")
oil.setup({
	skip_confirm_for_simple_edits = true,
	prompt_save_on_select_new_entry = false,
	watch_for_changes = true,
	keymaps = { ["<Esc>"] = { "actions.close", mode = "n" } },
	view_options = {
		show_hidden = true,
		is_always_hidden = function(name)
			return name == ".git" or name == ".jj"
		end,
	},
	float = { max_height = 20, max_width = 60 },
})

vim.keymap.set("n", "<C-Space>", function() snacks.picker.files() end, { desc = "Find files" })
vim.keymap.set("n", "<leader><Space>", function() snacks.picker.grep() end, { desc = "Search file contents" })
vim.keymap.set("n", "<leader>e", oil.open_float, { desc = "Browse files with Oil" })
vim.keymap.set("n", "<leader>s", function() snacks.picker.pick() end, { desc = "Choose a picker" })
