local function gh(repo)
	return "https://github.com/" .. repo
end

-- [[ p5.js sketchspaces ]]
-- Editor support for p5.js: live-reloading dev server, library manager,
-- gist sync, built-in docs, and 100+ `p5-` snippets (auto-loaded by LuaSnip).
--
-- A sketchspace is just a directory containing a `p5.json` file. Create one
-- with `:P5 create <name>` and open it up with `:P5 server`.
--
-- NOTE: `p5d` (the dev-server daemon) is installed by the `PackChanged`
--  handler in `lua/pack.lua`. See `:P5Health` if something looks broken.
vim.pack.add({ { src = gh("prjctimg/p5.nvim"), version = vim.version.range("0.8.*") } })

require("p5").setup({
	server = {
		port = 8000,
		auto_open_browser = true,
	},
	-- "global" keeps the classic `function setup()` / `function draw()` style
	-- and skips the global-vs-instance prompt on create. Set to nil to prompt.
	sketch = {
		mode = "global",
	},
	cdp = {
		enabled = false,
	},
})

-- WORKAROUND (p5d v0.1.1, the latest release): `p5d --version` is not
-- implemented and instead starts the dev server in the current directory,
-- scaffolding a sketch (p5.json, sketch.js, tsconfig.json, assets/) there.
-- The plugin calls it on every startup to check for a p5d update, so replace
-- that check with "install the binary if missing, otherwise assume current".
-- Remove this once a p5d release that supports `--version` is available.
local p5_server = require("p5.server")
p5_server.check_update = function(opts, cb)
	if type(opts) == "function" then cb = opts end
	p5_server.ensure_binary(function(ok)
		if cb then cb(ok) end
	end)
end

-- `<leader>p` is otherwise unused in this config, so these are conflict-free.
vim.keymap.set("n", "<leader>p5", "<cmd>P5<CR>", { desc = "p5: menu" })
vim.keymap.set("n", "<leader>pc", "<cmd>P5 create<CR>", { desc = "p5: [C]reate sketch" })
vim.keymap.set("n", "<leader>ps", "<cmd>P5 server<CR>", { desc = "p5: toggle [S]erver" })
vim.keymap.set("n", "<leader>pi", "<cmd>P5 install ", { desc = "p5: [I]nstall library" })
vim.keymap.set("n", "<leader>pl", "<cmd>P5 list<CR>", { desc = "p5: [L]ist sketchspaces" })
vim.keymap.set("n", "<leader>ph", "<cmd>P5Health<CR>", { desc = "p5: [H]ealth check" })

-- vim: ts=2 sts=2 sw=2 et
