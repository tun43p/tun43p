local M = {}

-- keys shared by every terminal we open: shells and the Claude panel (plugins/claudecode.lua)
function M.keys(buf)
	-- keep terminals out of bufferline and <C-n>/<C-p> buffer cycling
	vim.bo[buf].buflisted = false
	-- <Esc> leaves terminal mode like anywhere else in Neovim; <C-q> sends the program the Escape it no longer gets
	vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { buffer = buf, desc = "Terminal: normal mode" })
	vim.keymap.set("t", "<C-q>", "<Esc>", { buffer = buf, desc = "Terminal: send Escape" })
	-- same Alt keys as normal mode (plugins/nvim-tmux-navigation.lua) to leave the terminal
	for key, dir in pairs({ h = "Left", j = "Down", k = "Up", l = "Right", Left = "Left", Down = "Down", Up = "Up", Right = "Right" }) do
		vim.keymap.set("t", "<A-" .. key .. ">", "<cmd>TmuxNavigate" .. dir .. "<cr>", { buffer = buf })
	end
end

-- open a shell in a new window; where = the command that creates it ("belowright 15split", "vsplit", "tab split")
function M.open(where)
	-- split from the editor: splitting neo-tree (or another special window) squeezes the shell into its column
	if vim.bo.buftype ~= "" then
		for _, win in ipairs(vim.api.nvim_tabpage_list_wins(0)) do
			if vim.bo[vim.api.nvim_win_get_buf(win)].buftype == "" then
				vim.api.nvim_set_current_win(win)
				break
			end
		end
	end
	vim.cmd(where)
	vim.cmd.terminal()
	M.keys(vim.api.nvim_get_current_buf())
end

-- the whole workspace in one go: a shell under the editor, Claude on the right
function M.ide()
	M.open("belowright 15split")
	vim.cmd.wincmd("p")
	-- opening the shell queued a :startinsert (core/settings.lua) that would now land in the editor
	vim.cmd.stopinsert()
	vim.cmd("ClaudeCode")
end

return M
