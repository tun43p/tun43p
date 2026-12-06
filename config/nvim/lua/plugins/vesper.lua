local M = {}

M.spec = { src = "https://github.com/datsfilipe/vesper.nvim" }

function M.config()
	-- the plugin italicizes almost everything by default: keep italics for comments only
	require("vesper").setup({
		transparent = true, -- no background of its own: the Terminal profile's (translucent) background shows through
		italics = { comments = true, keywords = false, functions = false, strings = false, variables = false },
	})
	vim.cmd.colorscheme("vesper")
end

return M
