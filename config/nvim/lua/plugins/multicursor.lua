local M = {}

M.spec = { src = "https://github.com/jake-stewart/multicursor.nvim", version = "1.0" }

function M.config()
	local mc = require("multicursor-nvim")
	mc.setup()

	local map = vim.keymap.set
	map({ "n", "x" }, "<leader>d", function()
		mc.matchAddCursor(1)
	end, { desc = "Add cursor at next match" })
	map({ "n", "x" }, "<leader>D", function()
		mc.matchSkipCursor(1)
	end, { desc = "Skip to next match" })
	map({ "n", "x" }, "<leader>j", function()
		mc.lineAddCursor(1)
	end, { desc = "Add cursor below" })
	map({ "n", "x" }, "<leader>k", function()
		mc.lineAddCursor(-1)
	end, { desc = "Add cursor above" })

	-- only active while several cursors exist: <Esc> re-enables them, then clears them
	mc.addKeymapLayer(function(layer_map)
		layer_map("n", "<esc>", function()
			if not mc.cursorsEnabled() then
				mc.enableCursors()
			else
				mc.clearCursors()
			end
		end)
	end)
end

return M
