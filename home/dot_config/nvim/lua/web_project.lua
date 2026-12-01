local M = {}
local deno_markers = { "deno.json", "deno.jsonc", "deno.lock" }
local node_markers = { "package.json", "package-lock.json", "pnpm-lock.yaml", "yarn.lock", "bun.lock", "bun.lockb" }
local ts_markers = vim.list_extend({ "tsconfig.json", "jsconfig.json" }, node_markers)

function M.root_for(server)
	return function(bufnr, on_dir)
		local deno = vim.fs.root(bufnr, deno_markers)
		local node = deno and vim.fs.root(bufnr, node_markers)
		-- Both roots are ancestors of the file. The nearer explicit project wins; ties go to Deno.
		if deno and (not node or #deno >= #node) then
			if server == "deno" then on_dir(deno) end
		elseif server == "ts" then
			local root = vim.fs.root(bufnr, ts_markers)
			if root then on_dir(root) end
		end
	end
end

return M
