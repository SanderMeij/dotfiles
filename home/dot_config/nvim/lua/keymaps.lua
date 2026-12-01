local map = vim.keymap.set

map("n", "<Space>", "<Nop>")

-- Keep search matches centered.
for _, key in ipairs({ "n", "N", "*", "#", "g*", "g#" }) do
	map("n", key, key .. "zz")
end

-- Keep the visual selection after indenting, and preserve the register when pasting.
map("x", "<", "<gv")
map("x", ">", ">gv")
map("x", "p", "P")
map({ "n", "x" }, "j", "gj")
map({ "n", "x" }, "k", "gk")

map("n", "<leader>/", "gcc", { remap = true, desc = "Toggle line comment" })
map("x", "<leader>/", "gc", { remap = true, desc = "Toggle selection comment" })

-- Move between Neovim splits without depending on tmux or Herdr.
for _, key in ipairs({ "h", "j", "k", "l" }) do
	map("n", "<C-" .. key .. ">", "<C-w>" .. key, { desc = "Move to split: " .. key })
end

map("n", "<leader>r", function()
	local session = vim.fn.stdpath("state") .. "/restart_session.vim"
	vim.fn.mkdir(vim.fs.dirname(session), "p")
	local escaped = vim.fn.fnameescape(session)
	vim.cmd("mksession! " .. escaped)
	vim.cmd("restart source " .. escaped)
end, { desc = "Restart Neovim and restore the session" })

map("n", "<leader>i", "<cmd>Inspect<cr>", { desc = "Inspect highlights" })
map("n", "<leader>q", "<cmd>confirm qa<cr>", { desc = "Quit Neovim" })
map("n", "?", "<cmd>set hlsearch!<cr>", { desc = "Toggle search highlights" })

map("n", "<leader>yp", function()
	local path = vim.fn.fnamemodify(vim.fn.expand("%"), ":.")
	vim.fn.setreg("+", path)
	print("Yanked path: " .. path)
end, { desc = "Copy relative file path" })
