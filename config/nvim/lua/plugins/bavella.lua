local M = {}

-- no spec: loaded from the local clone (setup.sh), so palette edits show after `cargo run`, without a push and an update
function M.config()
	vim.opt.rtp:prepend(vim.env.BAVELLA)
	-- no background of its own: the Terminal profile's (translucent) background shows through
	require("bavella").setup({ transparent = true })
	vim.cmd.colorscheme("bavella")
end

return M
