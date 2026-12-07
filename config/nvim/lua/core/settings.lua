-- set <space> as the leader key
vim.g.mapleader = " "
vim.g.maplocalleader = "  "

-- set highlight on search
vim.o.hlsearch = true

-- show line numbers
vim.wo.number = true
vim.wo.relativenumber = true

-- keep signcolumn on by default
vim.wo.signcolumn = "yes"

-- sync clipboard between os and neovim
vim.o.clipboard = "unnamedplus"

-- enable break indent
vim.o.breakindent = true

-- disable backup or swap files
vim.opt.backup = false
vim.opt.writebackup = false
vim.opt.swapfile = false

-- save undo history
vim.o.undofile = true
vim.opt.undodir = os.getenv("HOME") .. "/.vim/undodir"

-- case sensitive searching unless \C or capital in search
vim.o.ignorecase = true
vim.o.smartcase = true

-- dicrease update time
vim.o.updatetime = 250
vim.o.ttimeoutlen = 0

-- set completeopt to have a better completion experience
vim.o.completeopt = "menuone,noselect"

-- built-in completion as you type: LSP (omnifunc) first, then words from open buffers; <C-y> accepts
vim.o.autocomplete = true
vim.o.complete = "o,.,w,b"

-- don't show modes
vim.opt.showmode = false

-- hide cmdline when not in use
vim.opt.cmdheight = 0

-- experimental built-in message/cmdline UI: no "Press ENTER", messages go to a corner with cmdheight=0
local ok_ui2, ui2 = pcall(require, "vim._core.ui2")
if ok_ui2 then
	ui2.enable({})
end

-- open splits on the right and below
vim.opt.splitbelow = true
vim.opt.splitright = true

-- indentation
vim.opt.autoindent = true
vim.opt.smartindent = true
vim.opt.smarttab = true
vim.opt.tabstop = 2
vim.opt.softtabstop = 2
vim.opt.shiftwidth = 2

-- always use spaces instead of tabes
vim.opt.expandtab = true

-- enable code wrap and

-- setup line breaks
vim.opt.wrap = true
vim.opt.linebreak = true
vim.opt.showbreak = "↳"

-- start scrolling when we are 8 lines aways from borders
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 15
vim.opt.sidescroll = 5

-- disable netrw
vim.g.loaded_netrwPlugin = 1
vim.g.loaded_netrw = 1

-- disable unused providers
vim.g.loaded_perl_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_python3_provider = 0

-- built-in opt plugins: :Undotree and :DiffTool
vim.cmd.packadd("nvim.undotree")
vim.cmd.packadd("nvim.difftool")

-- terminal mode is where you type, so give it the Insert-mode bar instead of the default block
vim.opt.guicursor:append("t:ver25")

-- auto enter terminal mode when switching to a terminal buffer
vim.api.nvim_create_autocmd({ "BufEnter", "TermOpen" }, {
	pattern = "term://*",
	callback = function()
		vim.cmd("startinsert")
		vim.opt_local.winbar = ""
	end,
})

-- let the bell of terminal buffers through (Claude Code rings it when it needs input), keep the others off
-- 'belloff' cannot say "all but term", so list every other event this Neovim knows; empty list = leave the default
local bells = vim.tbl_filter(function(event)
	return event ~= "all" and event ~= "term"
end, vim.fn.getcompletion("set belloff=", "cmdline"))
if #bells > 0 then
	vim.o.belloff = table.concat(bells, ",")
end

-- reload buffers changed on disk: Claude edits files while we stay inside the same Neovim
-- shortcut: no refresh while typing in the Claude terminal, only on leaving it or going idle; add a file watcher if that ever matters
vim.api.nvim_create_autocmd({ "FocusGained", "BufEnter", "CursorHold", "TermLeave" }, {
	callback = function()
		-- :checktime is an error inside the command-line window (q:)
		if vim.fn.getcmdwintype() == "" then
			vim.cmd("checktime")
		end
	end,
})

-- change cwd to the argument passed to nvim (e.g. `nvim $RIG`)
vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		local arg = vim.fn.argv(0)
		if arg ~= "" and vim.fn.isdirectory(arg) == 1 then
			vim.cmd("cd " .. vim.fn.fnameescape(arg))
		end
	end,
})

-- colorcolumn at 80 for files
-- vim.api.nvim_create_autocmd("FileType", {
-- 	pattern = { "markdown", "javascript", "javascriptreact", "typescript", "typescriptreact" },
-- 	callback = function()
-- 		vim.opt_local.colorcolumn = "80"
-- 	end,
-- })
