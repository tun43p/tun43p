local M = {}

-- every mode worth listing, in display order for a same key
local MODES = { "n", "x", "i", "c", "t", "o" }

-- leader maps first, then the other described maps, then the undescribed ones; alphabetical inside each group
function M.sort(maps)
	table.sort(maps, function(a, b)
		if a.rank ~= b.rank then
			return a.rank < b.rank
		end
		local la, lb = a.shown:lower(), b.shown:lower()
		if la ~= lb then
			return la < lb
		end
		if a.shown ~= b.shown then
			return a.shown < b.shown
		end
		return a.mode_rank < b.mode_rank
	end)
	return maps
end

-- global and buffer-local maps of the current buffer
local function collect()
	local leader = vim.g.mapleader or "\\"
	local maps = {}
	for mode_rank, mode in ipairs(MODES) do
		local raw = vim.list_extend(vim.api.nvim_get_keymap(mode), vim.api.nvim_buf_get_keymap(0, mode))
		for _, map in ipairs(raw) do
			local is_leader = map.lhs:sub(1, #leader) == leader
			local shown = (is_leader and "<leader>" .. map.lhs:sub(#leader + 1) or map.lhs):gsub(" ", "<Space>")
			local desc = (map.desc or map.rhs or ""):gsub("\n", " ")
			table.insert(maps, {
				lhs = map.lhs,
				mode = mode,
				mode_rank = mode_rank,
				shown = shown,
				desc = desc ~= "" and desc or "(Lua function)",
				rank = is_leader and 1 or (map.desc and 2 or 3),
			})
		end
	end
	return maps
end

-- Telescope's own keymaps picker lists the same maps but cannot sort them
function M.pick()
	local maps = M.sort(collect())

	local width = 0
	for _, map in ipairs(maps) do
		width = math.max(width, vim.fn.strdisplaywidth(map.shown))
	end

	local actions = require("telescope.actions")
	local action_state = require("telescope.actions.state")
	local displayer = require("telescope.pickers.entry_display").create({
		separator = "  ",
		items = { { width = math.min(width, 32) }, { width = 1 }, { remaining = true } },
	})

	require("telescope.pickers")
		.new({}, {
			prompt_title = "Keymaps",
			finder = require("telescope.finders").new_table({
				results = maps,
				entry_maker = function(map)
					return {
						value = map,
						ordinal = map.shown .. " " .. map.desc,
						display = function()
							return displayer({ map.shown, { map.mode, "Comment" }, map.desc })
						end,
					}
				end,
			}),
			sorter = require("telescope.config").values.generic_sorter({}),
			attach_mappings = function(prompt_bufnr)
				actions.select_default:replace(function()
					local selection = action_state.get_selected_entry()
					actions.close(prompt_bufnr)
					if selection then
						-- run the mapping as if it had been typed
						local keys = vim.api.nvim_replace_termcodes(selection.value.lhs, true, false, true)
						vim.api.nvim_feedkeys(keys, "t", true)
					end
				end)
				return true
			end,
		})
		:find()
end

return M
