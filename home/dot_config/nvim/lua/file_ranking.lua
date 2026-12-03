local M = {}
local executable = vim.fn.exepath("rander")
if executable == "" then
	local local_bin = vim.fn.expand("~/.local/bin/rander")
	if vim.fn.executable(local_bin) == 1 then executable = local_bin end
end

local function key(cwd, name)
	if name == "" then return end
	local path = name:sub(1, 1) == "/" and name or vim.fs.joinpath(cwd, name)
	local relative = vim.fs.relpath(cwd, vim.fs.normalize(path))
	if not relative or relative:find("[\r\n]") then return end
	-- Keep a leading dash from becoming a Rander command-line option.
	return relative:sub(1, 1) == "-" and "./" .. relative or relative
end

function M.setup()
	if executable == "" then return false end
	vim.api.nvim_create_autocmd("BufEnter", {
		group = vim.api.nvim_create_augroup("DotfilesFileRanking", { clear = true }),
		callback = function(event)
			if vim.bo[event.buf].buftype ~= "" then return end
			local cwd = vim.fs.normalize(vim.fn.getcwd(0))
			local name = vim.api.nvim_buf_get_name(event.buf)
			local stat = vim.uv.fs_stat(name)
			local relative = key(cwd, name)
			if stat and stat.type == "file" and relative then
				vim.system({ executable, cwd, "add", relative }, { timeout = 2000 }, function() end)
			end
		end,
	})
	return true
end

local function ranking(cwd, active)
	local args = { executable, cwd, "get", "--active" }
	vim.list_extend(args, vim.tbl_keys(active))
	local async = require("snacks.picker.util.async").running()
	local result
	async:schedule(function()
		local ok = pcall(vim.system, args, { stdin = "", text = true, timeout = 3000 }, function(response)
			result = response
			async:resume()
		end)
		if not ok then result = { code = 1 } end
	end)
	if not result then async:suspend() end
	return result.code == 0 and vim.split(result.stdout or "", "\n", { plain = true, trimempty = true }) or {}
end

function M.finder(opts, ctx)
	local cwd = vim.fs.normalize(ctx.filter.cwd)
	local current = key(cwd, vim.api.nvim_buf_get_name(ctx.filter.current_buf))
	local active = {}
	for _, buf in ipairs(vim.api.nvim_list_bufs()) do
		if vim.api.nvim_buf_is_loaded(buf) and vim.bo[buf].buftype == "" then
			local relative = key(cwd, vim.api.nvim_buf_get_name(buf))
			if relative and relative ~= current then active[relative] = true end
		end
	end

	local find = require("snacks.picker.source.files").files(opts, ctx)
	return function(cb)
		local items, by_key = {}, {}
		find(function(item)
			local relative = key(cwd, item.file)
			if not relative or relative ~= current then
				items[#items + 1] = { item = item, key = relative }
				if relative then by_key[relative] = item end
			end
		end)
		local ranked = ranking(cwd, active)
		local emitted = {}
		local function emit(item)
			if item and not emitted[item] then emitted[item] = true; cb(item) end
		end
		-- Only emit files found by Snacks, respecting hidden/ignored toggles and exclusions.
		for _, relative in ipairs(ranked) do if active[relative] then emit(by_key[relative]) end end
		for _, entry in ipairs(items) do if active[entry.key] then emit(entry.item) end end
		for _, relative in ipairs(ranked) do emit(by_key[relative]) end
		for _, entry in ipairs(items) do emit(entry.item) end
	end
end

return M
