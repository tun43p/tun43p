local M = {}

M.spec = { src = "https://github.com/vague-theme/vague.nvim" }

function M.config()
	-- no background of its own: the Terminal profile's (translucent) background shows through
	require("vague").setup({ transparent = true })
	vim.cmd.colorscheme("vague")
end

return M
