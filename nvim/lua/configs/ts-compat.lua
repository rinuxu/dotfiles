-- Neovim 0.12 removed the `all = false` option for query predicates/directives:
-- handlers now always receive a list of nodes per capture. nvim-treesitter's
-- frozen `master` branch still registers handlers expecting a single node,
-- which breaks e.g. markdown code-fence injections (LSP hover, `K`).
-- This shim adapts such handlers by passing the last node of each capture.
local query = vim.treesitter.query

local function single_node_match(handler)
	return function(match, ...)
		local m = {}
		for id, nodes in pairs(match) do
			m[id] = type(nodes) == "table" and nodes[#nodes] or nodes
		end
		return handler(m, ...)
	end
end

for _, name in ipairs({ "add_predicate", "add_directive" }) do
	local orig = query[name]
	query[name] = function(n, handler, opts)
		if type(opts) == "table" and opts.all == false then
			handler = single_node_match(handler)
		end
		return orig(n, handler, opts)
	end
end
