local M = {}

M.spec = { src = "https://github.com/coder/claudecode.nvim" }

function M.config()
	-- Claude Code runs in a Neovim split (not a tmux pane), so the setup is the same with or without tmux.
	require("claudecode").setup({
		terminal = { provider = "native" },
		-- inherited $TMUX makes Claude wrap its OSC queries in tmux passthrough, which Neovim's terminal prints as "11;?"
		env = { TMUX = "" },
	})

	vim.api.nvim_create_autocmd("FileType", {
		pattern = "claudecode",
		callback = function(args)
			-- keep the Claude terminal out of bufferline and <tab> buffer cycling
			vim.bo[args.buf].buflisted = false
			-- <Esc> leaves terminal mode like anywhere else in Neovim; <C-q> sends Claude the Escape it no longer gets
			vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { buffer = args.buf, desc = "Claude: normal mode" })
			vim.keymap.set("t", "<C-q>", "<Esc>", { buffer = args.buf, desc = "Claude: send Escape" })
			-- same Alt keys as normal mode (plugins/nvim-tmux-navigation.lua) to leave the Claude terminal
			for key, dir in pairs({ h = "Left", j = "Down", k = "Up", l = "Right", Left = "Left", Down = "Down", Up = "Up", Right = "Right" }) do
				vim.keymap.set("t", "<A-" .. key .. ">", "<cmd>TmuxNavigate" .. dir .. "<cr>", { buffer = args.buf })
			end
		end,
	})

	vim.keymap.set("n", "<leader>ac", "<cmd>ClaudeCode<cr>", { desc = "Claude: toggle" })
	vim.keymap.set("n", "<leader>af", "<cmd>ClaudeCodeFocus<cr>", { desc = "Claude: focus" })
	vim.keymap.set("n", "<leader>ar", "<cmd>ClaudeCode --resume<cr>", { desc = "Claude: resume a session" })
	vim.keymap.set("n", "<leader>ab", "<cmd>ClaudeCodeAdd %<cr>", { desc = "Claude: add current file" })
	vim.keymap.set("v", "<leader>as", "<cmd>ClaudeCodeSend<cr>", { desc = "Claude: send selection" })
	vim.keymap.set("n", "<leader>aa", "<cmd>ClaudeCodeDiffAccept<cr>", { desc = "Claude: accept diff" })
	vim.keymap.set("n", "<leader>ad", "<cmd>ClaudeCodeDiffDeny<cr>", { desc = "Claude: deny diff" })
end

return M
