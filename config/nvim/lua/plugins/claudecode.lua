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
			require("utils.terminal").keys(args.buf)
		end,
	})

	vim.keymap.set("n", "<leader>cc", "<cmd>ClaudeCode<cr>", { desc = "Claude: toggle" })
	vim.keymap.set("n", "<leader>cf", "<cmd>ClaudeCodeFocus<cr>", { desc = "Claude: focus" })
	vim.keymap.set("n", "<leader>cr", "<cmd>ClaudeCode --resume<cr>", { desc = "Claude: resume a session" })
	vim.keymap.set("n", "<leader>cb", "<cmd>ClaudeCodeAdd %<cr>", { desc = "Claude: add current file" })
	vim.keymap.set("x", "<leader>cs", "<cmd>ClaudeCodeSend<cr>", { desc = "Claude: send selection" })
	vim.keymap.set("n", "<leader>ca", "<cmd>ClaudeCodeDiffAccept<cr>", { desc = "Claude: accept diff" })
	vim.keymap.set("n", "<leader>cd", "<cmd>ClaudeCodeDiffDeny<cr>", { desc = "Claude: deny diff" })
end

return M
