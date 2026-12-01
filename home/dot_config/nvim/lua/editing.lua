-- Opening delimiters are tight; closing delimiters include interior spaces.
local surrounds = {}
for _, pair in ipairs({ { "(", ")" }, { "{", "}" }, { "<", ">" }, { "[", "]" } }) do
	local left, right = unpack(pair)
	surrounds[left] = { add = { left, right }, delete = "^(.)().-(.)()$" }
	surrounds[right] = { add = { left .. " ", " " .. right }, delete = "^(. ?)().-( ?.)()$" }
end
require("nvim-surround").setup({ surrounds = surrounds })
vim.keymap.set("n", "s", "<Plug>(nvim-surround-normal)", { desc = "Surround a motion" })

require("various-textobjs").setup({
	keymaps = { useDefaults = true, disabledDefaults = { "r" } },
})

require("full_visual_line").setup({})
