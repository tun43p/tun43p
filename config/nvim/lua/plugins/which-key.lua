local M = {}

M.spec = {
	src = "https://github.com/folke/which-key.nvim",
}

function M.config()
	vim.o.timeout = true
	vim.o.timeoutlen = 300
	require("which-key").setup({
		-- names of the key families, shown in the popup after <leader>
		spec = {
			{
				mode = { "n", "x" },
				{ "<leader>c", group = "Claude" },
				{ "<leader>f", group = "Find" },
				{ "<leader>g", group = "Git" },
				{ "<leader>gh", group = "Hunks" },
				{ "<leader>l", group = "LSP: go to" },
				{ "<leader>m", group = "Minimap / Markdown" },
				{ "<leader>n", group = "Notifications" },
				{ "<leader>o", group = "Open split" },
				{ "<leader>p", group = "LSP: actions" },
				{ "<leader>q", group = "Quit / close" },
				{ "<leader>r", group = "Reload" },
				{ "<leader>t", group = "Terminal" },
			},
		},
	})
end

return M
