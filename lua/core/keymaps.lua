-- Set leader key to Space
vim.g.mapleader = " "
vim.g.maplocalleader = " "

local keymap = vim.keymap 

-- ==========================================
-- GENERAL QUALITY OF LIFE
-- ==========================================
keymap.set("n", "<leader>w", "<cmd>w<CR>", { desc = "Save file" })
keymap.set("n", "<leader>q", "<cmd>q<CR>", { desc = "Quit" })
keymap.set("n", "<leader>h", "<cmd>nohlsearch<CR>", { desc = "Clear search highlights" })

-- ==========================================
-- WINDOW NAVIGATION
-- ==========================================
keymap.set("n", "<C-h>", "<C-w>h", { desc = "Go to Left Window" })
keymap.set("n", "<C-j>", "<C-w>j", { desc = "Go to Lower Window" })
keymap.set("n", "<C-k>", "<C-w>k", { desc = "Go to Upper Window" })
keymap.set("n", "<C-l>", "<C-w>l", { desc = "Go to Right Window" })

keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" })
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" })
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" })

-- ==========================================
-- PLUGIN KEYMAPS (Community Standards)
-- ==========================================

-- 1. Telescope (Fuzzy Finder)
-- The standard prefix is 'f' for 'find'
keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<cr>", { desc = "Fuzzy find files" })
keymap.set("n", "<leader>fs", "<cmd>Telescope live_grep<cr>", { desc = "Find string/text (live grep)" })
keymap.set("n", "<leader>fc", "<cmd>Telescope grep_string<cr>", { desc = "Find string under cursor" })
keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<cr>", { desc = "Find active buffers" })

-- 2. Oil (File Explorer)
-- '-' is the universal Oil shortcut to "go up a directory"
keymap.set("n", "-", "<cmd>Oil<CR>", { desc = "Open parent directory" })
keymap.set("n", "<leader>e", "<cmd>Oil<CR>", { desc = "Open file explorer" })

-- 3. Gitsigns (Git Integration)
-- The standard prefix is 'g' for 'git'
keymap.set("n", "<leader>gp", ":Gitsigns preview_hunk<CR>", { desc = "Preview git hunk" })
keymap.set("n", "<leader>gb", ":Gitsigns blame_line<CR>", { desc = "Git blame line" })
keymap.set("n", "<leader>gd", ":Gitsigns diffthis<CR>", { desc = "Git diff against index" })

-- ==========================================
-- LSP KEYMAPS (Preview)
-- ==========================================
-- Note: These will be formally attached in lua/plugins/lsp.lua 
-- so they only activate when you open a Python/Fortran/Nix file!
--
-- gd         : Go to definition
-- gr         : Go to references
-- K          : Hover documentation
-- <leader>rn : Rename variable
-- <leader>ca : Code actions (Quick fixes)
