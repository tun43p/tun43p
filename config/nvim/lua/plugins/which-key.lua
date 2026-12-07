local M = {}

M.spec = {
	src = "https://github.com/folke/which-key.nvim",
}

function M.config()
	vim.o.timeout = true
	vim.o.timeoutlen = 300
	require("which-key").setup({
		-- popup layout: "classic" (full-width bottom bar), "modern" (centred bottom box) or "helix" (list, bottom right)
		preset = "helix",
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

	-- the popup takes the float background by default: use the editor's (transparent) one, keep the float colours for
	-- the border and the title
	local function fg(name)
		return vim.api.nvim_get_hl(0, { name = name, link = false }).fg
	end
	vim.api.nvim_set_hl(0, "WhichKeyNormal", { link = "Normal" })
	vim.api.nvim_set_hl(0, "WhichKeyBorder", { fg = fg("FloatBorder") })
	vim.api.nvim_set_hl(0, "WhichKeyTitle", { fg = fg("FloatTitle") })
end

return M
