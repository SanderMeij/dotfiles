local snacks = require("snacks")

local function switch_to(source)
	return function(picker)
		local query = picker.input:get()
		local opts = { cwd = picker:cwd(), hidden = picker.opts.hidden, ignored = picker.opts.ignored }
		opts[source == "files" and "pattern" or "search"] = query
		picker:close()
		snacks.picker.pick(source, opts)
	end
end

snacks.setup({
	picker = {
		enabled = true,
		sources = {
			files = {
				hidden = true,
				exclude = { ".jj", ".lake" },
				layout = { preset = "dropdown", preview = false },
				matcher = { frecency = true, sort_empty = true },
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
