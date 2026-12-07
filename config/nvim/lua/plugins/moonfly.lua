local M = {}

M.spec = { src = "https://github.com/bluz71/vim-moonfly-colors" }

function M.config()
	-- no background of its own: the Terminal profile's (translucent) background shows through
	vim.g.moonflyTransparent = true
	vim.cmd.colorscheme("moonfly")
end

return M
