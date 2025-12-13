require "nvchad.mappings"

local map = vim.keymap.set
local nomap = vim.keymap.del
local opts = { silent = true }

map("n", ";", ":", { desc = "CMD enter command mode" })
map("i", "jk", "<ESC>")

-- Stay in indent mode
map("v", "<", "<gv", opts)
map("v", ">", ">gv", opts)
-- map({ "n", "i", "v" }, "<C-s>", "<cmd> w <cr>")

-- Move text up and down
map("v", "<A-j>", ":m .+1<CR>==")
map("v", "<A-k>", ":m .-2<CR>==")
map("x", "J", ":move '>+1<CR>gv-gv")
map("x", "K", ":move '<-2<CR>gv-gv")
map("x", "<A-j>", ":move '>+1<CR>gv-gv")
map("x", "<A-k>", ":move '<-2<CR>gv-gv")
map("v", "p", '"_dP')

-- Navigate buffers
map("n", "<S-l>", function()
  require("nvchad.tabufline").next()
end, { desc = "buffer goto next" })

map("n", "<S-h>", function()
  require("nvchad.tabufline").prev()
end, { desc = "buffer goto prev" })

-- Tmux find file
map("n", "<c-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>")

-- Remove highlighting when searching
map("n", "<c-s>", ":noh<cr>")

-- Terminal --
-- lvim.builtin["terminal"].open_mapping = [[<c-\>]]
-- Better terminal navigation
map("t", "<C-h>", "<C-\\><C-N><C-w>h")
map("t", "<C-j>", "<C-\\><C-N><C-w>j")
map("t", "<C-k>", "<C-\\><C-N><C-w>k")
map("t", "<C-l>", " <C-\\><C-N><C-w>l")

-- Center the view when scrolling half page up/down
map("n", "<C-d>", "<C-d>zz")
map("n", "<C-u>", "<C-u>zz")

-- Center view when scrolling
map("n", "n", "nzz")
map("n", "N", "Nzz")

-- Open tree with leader+e
nomap("n", "<C-n>")

map("n", "gl", '<cmd>lua vim.diagnostic.open_float()<CR>', opts)
