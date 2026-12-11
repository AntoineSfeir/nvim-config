-- KEYBINDS (plugin-specific keymaps live in their lua/plugins/*.lua files)
vim.g.mapleader = " "

-- Move selected lines up/down (like Alt+Up/Down in VS Code)
vim.keymap.set("v", "J", ":m '>+1<CR>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "K", ":m '<-2<CR>gv=gv", { desc = "Move selection up" })

vim.keymap.set("n", "J", "mzJ`z", { desc = "Join lines (keep cursor)" })
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "Half page down (centered)" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "Half page up (centered)" })
vim.keymap.set("n", "n", "nzzzv", { desc = "Next search result (centered)" })
vim.keymap.set("n", "N", "Nzzzv", { desc = "Prev search result (centered)" })

-- Paste over selection without clobbering the clipboard
vim.keymap.set("x", "<leader>p", [["_dP]], { desc = "Paste (keep clipboard)" })
-- Delete without clobbering the clipboard (capital D: <leader>d is the debug group)
vim.keymap.set({ "n", "v" }, "<leader>D", [["_d]], { desc = "Delete to void register" })

-- sometimes in insert mode, control-c doesn't exactly work like escape
vim.keymap.set("i", "<C-c>", "<Esc>")

-- Quickfix / location list navigation
vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz", { desc = "Next quickfix item" })
vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz", { desc = "Prev quickfix item" })
vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz", { desc = "Next loclist item" })
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz", { desc = "Prev loclist item" })

-- Window navigation: <C-h>/<C-l> are handled by vim-tmux-navigator
-- (see plugins/oneliners.lua) so they also cross into tmux panes.

-- What the heck is Ex mode?
vim.keymap.set("n", "Q", "<nop>")

-- lint / format php files for LC
vim.keymap.set("n", "<leader>cc", "<cmd>!php-cs-fixer fix % --using-cache=no<cr>", { desc = "php-cs-fixer current file" })

-- Replace all instances of word under cursor
vim.keymap.set("n", "<leader>s", [[:s/\<<C-r><C-w>\>//gI<Left><Left><Left>]], { desc = "Substitute word under cursor" })

-- make file executable (<leader>cx: bare <leader>x would shadow the Trouble
-- <leader>x… group and add a keymap-timeout delay)
vim.keymap.set("n", "<leader>cx", "<cmd>!chmod +x %<CR>", { silent = true, desc = "chmod +x current file" })

-- yank into clipboard even if on ssh
vim.keymap.set("n", "<leader>y", "<Plug>OSCYankOperator", { desc = "Yank to system clipboard (OSC)" })
vim.keymap.set("v", "<leader>y", "<Plug>OSCYankVisual", { desc = "Yank to system clipboard (OSC)" })

-- reload config / source current file
vim.keymap.set("n", "<leader>rl", "<cmd>source ~/.config/nvim/init.lua<cr>", { desc = "Reload nvim config" })
vim.keymap.set("n", "<leader><leader>", function()
    vim.cmd("so")
end, { desc = "Source current file" })

vim.keymap.set("n", "<leader>u", vim.cmd.UndotreeToggle, { desc = "Toggle undotree" })
