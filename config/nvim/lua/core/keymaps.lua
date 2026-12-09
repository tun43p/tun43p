-- move normally between wrapped lines with k and j or up and down
vim.keymap.set(
	"n",
	"k",
	"v:count == 0 ? 'gk' : 'k'",
	{ expr = true, silent = true, desc = "Move normally between bottom wrapped lines" }
)

vim.keymap.set(
	"n",
	"<up>",
	"v:count == 0 ? 'gk' : 'k'",
	{ expr = true, silent = true, desc = "Move normally between bottom wrapped" }
)

vim.keymap.set(
	"n",
	"j",
	"v:count == 0 ? 'gj' : 'j'",
	{ expr = true, silent = true, desc = "Move normally between upper wrapped lines" }
)

vim.keymap.set(
	"n",
	"<down>",
	"v:count == 0 ? 'gj' : 'j'",
	{ expr = true, silent = true, desc = "Move normally between upper wrapped lines" }
)

-- move to the first and last symbols on the line with shift + h or shift + l
vim.keymap.set("n", "H", "^", { desc = "Move to first symbol" })
vim.keymap.set("n", "L", "$", { desc = "Move to last symbol" })

-- quit all
vim.keymap.set("n", "<leader>qa", "<cmd>qa<cr>", { silent = true, desc = "Quit all" })

-- quit window
vim.keymap.set("n", "<leader>qq", "<c-w>q", { silent = true, desc = "Quit window" })

-- quit split
vim.keymap.set("n", "<leader>qs", "<c-w>q", { silent = true, desc = "Quit split" })

-- Note: <leader>qb and <leader>qo are defined in plugins/mini.lua (mini.bufremove)

-- open split with <leader>oh or <leader>ov
vim.keymap.set("n", "<leader>oh", "<c-w>s", { desc = "Open horizontal split" })
vim.keymap.set("n", "<leader>ov", "<c-w>v", { desc = "Open vertical split" })

-- jump between splits with <leader> + arrow keys
vim.keymap.set("n", "<leader><Left>", "<c-w>h", { desc = "Jump to left split" })
vim.keymap.set("n", "<leader><Down>", "<c-w>j", { desc = "Jump to bottom split" })
vim.keymap.set("n", "<leader><Up>", "<c-w>k", { desc = "Jump to upper split" })
vim.keymap.set("n", "<leader><Right>", "<c-w>l", { desc = "Jump to right split" })

-- navigate between buffers
vim.keymap.set("n", "<tab>", "<cmd>BufferLineCycleNext<cr>", { silent = true, desc = "Navigate to next buffer" })
vim.keymap.set("n", "<s-tab>", "<cmd>BufferLineCyclePrev<cr>", { silent = true, desc = "Navigate to previous buffer" })
vim.keymap.set("n", "<C-n>", "<cmd>BufferLineCycleNext<cr>", { silent = true, desc = "Navigate to next buffer" })
vim.keymap.set("n", "<C-p>", "<cmd>BufferLineCyclePrev<cr>", { silent = true, desc = "Navigate to previous buffer" })

-- indenting in visual mode with tab or shift + tab
-- visual maps use "x", not "v": "v" also covers select mode, where snippet placeholders must take typed text
vim.keymap.set("x", "<tab>", ">gv", { desc = "Add a tabulation" })
vim.keymap.set("x", "<s-tab>", "<gv", { desc = "Remove a tabulation" })

-- mode to the end of yanked text after yank and paste
vim.cmd("xnoremap <silent> y y`]")
vim.cmd("nnoremap <silent> p p`]")

-- clean search highlight with <Esc> (<leader>c is the Claude prefix, see plugins/claudecode.lua)
vim.keymap.set("n", "<Esc>", "<cmd>nohlsearch<cr>", { desc = "Clean search highlight" })

-- jump to with cursor at middle of the screen
vim.keymap.set("n", "<C-d>", "<C-d>zz")
vim.keymap.set("n", "<C-u>", "<C-u>zz")
vim.keymap.set("n", "<C-f>", "<C-f>zz")
vim.keymap.set("n", "<C-b>", "<C-b>zz")

-- paste over a selection without yanking it: the built-in visual P does it, where "_dP lands one char off at end of line
vim.keymap.set("x", "p", "P", { desc = "Paste without yanking the selection" })

-- reload neovim config
vim.keymap.set("n", "<leader>rc", function()
	vim.cmd("source " .. vim.fn.stdpath("config") .. "/init.lua")
	vim.notify("Neovim config reloaded!", vim.log.levels.INFO)
end, { desc = "Reload config" })

-- undo history as a tree (built-in nvim.undotree, loaded in core/settings.lua)
vim.keymap.set("n", "<leader>u", "<cmd>Undotree<cr>", { desc = "Undo tree" })

-- terminals inside Neovim (the tmux-less setup, see utils/terminal.lua)
vim.keymap.set("n", "<leader>tt", function()
	require("utils.terminal").open("belowright 15split")
end, { desc = "Terminal below" })
vim.keymap.set("n", "<leader>tv", function()
	require("utils.terminal").open("vsplit")
end, { desc = "Terminal on the right" })
vim.keymap.set("n", "<leader>tb", function()
	require("utils.terminal").open("tab split")
end, { desc = "Terminal in a new tab" })
vim.keymap.set("n", "<leader>w", function()
	require("utils.terminal").ide()
end, { desc = "Workspace: shell below, Claude on the right" })
