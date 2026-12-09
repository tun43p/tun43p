local M = {}

M.spec = {
	{ src = "https://github.com/echasnovski/mini.pairs" },
	{ src = "https://github.com/echasnovski/mini.surround" },
	{ src = "https://github.com/echasnovski/mini.bufremove" },
	{ src = "https://github.com/echasnovski/mini.indentscope" },
	{ src = "https://github.com/echasnovski/mini.cursorword" },
	{ src = "https://github.com/echasnovski/mini.map" },
	{ src = "https://github.com/echasnovski/mini.starter" },
}

function M.config()
	-- pairs
	require("mini.pairs").setup({
		modes = { insert = true, command = false, terminal = false },
		mappings = {
			["("] = { action = "open", pair = "()", neigh_pattern = "[^\\]." },
			["["] = { action = "open", pair = "[]", neigh_pattern = "[^\\]." },
			["{"] = { action = "open", pair = "{}", neigh_pattern = "[^\\]." },
			[")"] = { action = "close", pair = "()", neigh_pattern = "[^\\]." },
			["]"] = { action = "close", pair = "[]", neigh_pattern = "[^\\]." },
			["}"] = { action = "close", pair = "{}", neigh_pattern = "[^\\]." },
			['"'] = { action = "closeopen", pair = '""', neigh_pattern = "[^\\].", register = { cr = false } },
			["'"] = { action = "closeopen", pair = "''", neigh_pattern = "[^%a\\].", register = { cr = false } },
			["`"] = { action = "closeopen", pair = "``", neigh_pattern = "[^\\].", register = { cr = false } },
		},
	})

	-- surround: under gs, since flash owns s (plugins/flash.lua) and "sa" would hijack a flash search starting with "a"
	require("mini.surround").setup({
		mappings = {
			add = "gsa",
			delete = "gsd",
			replace = "gsr",
			find = "gsf",
			find_left = "gsF",
			highlight = "gsh",
			update_n_lines = "gsn",
		},
	})

	-- bufremove
	require("mini.bufremove").setup({})
	vim.keymap.set("n", "<leader>qb", function()
		require("mini.bufremove").delete(0, false)
	end, { desc = "Quit buffer" })
	vim.keymap.set("n", "<leader>qo", function()
		local cur = vim.api.nvim_get_current_buf()
		for _, b in ipairs(vim.api.nvim_list_bufs()) do
			if b ~= cur and vim.api.nvim_buf_is_loaded(b) then
				pcall(require("mini.bufremove").delete, b, false)
			end
		end
	end, { desc = "Quit other buffers" })

	-- indentscope (animation disabled, disabled on certain filetypes)
	require("mini.indentscope").setup({
		symbol = "│",
		options = { try_as_border = true },
		draw = { animation = function() return 0 end },
	})
	vim.api.nvim_create_autocmd("FileType", {
		pattern = { "help", "neo-tree", "Trouble", "mason", "notify", "TelescopePrompt" },
		callback = function() vim.b.miniindentscope_disable = true end,
	})

	-- cursorword
	require("mini.cursorword").setup({ delay = 100 })

	-- map: opened on demand, the floating map would otherwise cover the Claude split on the right
	local map = require("mini.map")
	map.setup({
		-- braille: the default sextant glyphs are in no macOS font
		symbols = { encode = map.gen_encode_symbols.dot("4x2") },
		-- winblend > 0 would blend with black instead of the translucent terminal background
		window = { winblend = 0 },
		integrations = {
			map.gen_integration.builtin_search(),
			map.gen_integration.diagnostic(),
			map.gen_integration.gitsigns(),
		},
	})
	vim.api.nvim_set_hl(0, "MiniMapNormal", { link = "Normal" })
	vim.keymap.set("n", "<leader>mm", map.toggle, { desc = "Toggle minimap" })

	-- starter: home page of a bare `nvim`, with the same project list and the same switch as <leader>fp
	local starter = require("mini.starter")
	-- listed once: it runs fd over $DEVELOPER, and Starter evaluates its items again on every resize
	local projects
	starter.setup({
		items = {
			function()
				projects = projects or vim.list_slice(require("utils.pick_repo").list() or {}, 1, 8)
				return vim.tbl_map(function(repo)
					local parent = vim.fs.dirname(repo.display)
					return {
						-- repository name first: Starter filters on the start of the name
						name = vim.fs.basename(repo.display) .. (parent ~= "." and "  " .. parent or ""),
						action = function()
							-- leave the Starter buffer (it wipes itself once hidden), then switch like <leader>fp
							vim.cmd.enew()
							require("utils.pick_repo").open(repo)
						end,
						section = "Projects",
					}
				end, projects)
			end,
			starter.sections.recent_files(5, false),
			{ name = "Find file", action = "Telescope find_files", section = "Actions" },
			{ name = "New file", action = "enew", section = "Actions" },
			{ name = "Quit", action = "qall", section = "Actions" },
		},
	})
end

return M
