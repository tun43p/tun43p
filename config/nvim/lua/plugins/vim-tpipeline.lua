local M = {}

M.spec = {
	-- shortcut: fork branch fixes the nvim 0.13 fillchar crash (vimpostor/vim-tpipeline#81),
	-- switch back to vimpostor/vim-tpipeline without version once merged, then :packupdate vim-tpipeline
	src = "https://github.com/tun43p/vim-tpipeline",
	version = "fix-nvim-0.13-fillchar",
}

function M.config()
	if vim.env.TMUX == nil then
		return
	end
	-- autoembed: tpipeline overrides status-left/right when entering neovim
	vim.g.tpipeline_autoembed = 1
	-- restore tmux status-left/right to original values when leaving neovim
	vim.g.tpipeline_restore = 1
	-- hide neovim's own statusline (tpipeline renders it in the tmux bar)
	vim.opt.laststatus = 0
	-- lualine.setup() reruns on ColorScheme / OptionSet background and forces laststatus=2;
	-- scheduled because lualine re-registers its autocmds after ours on every setup
	local function hide()
		vim.schedule(function()
			vim.o.laststatus = 0
		end)
	end
	vim.api.nvim_create_autocmd("ColorScheme", { callback = hide })
	vim.api.nvim_create_autocmd("OptionSet", { pattern = "background", callback = hide })
end

return M
