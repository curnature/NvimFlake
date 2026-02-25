local opt = vim.opt

-- ==========================================
-- 1. THE "4-SPACE" LAW (Indentation)
-- ==========================================
opt.expandtab = true      -- Use spaces instead of tabs
opt.shiftwidth = 4        -- Size of an indent
opt.tabstop = 4           -- Number of spaces tabs count for
opt.softtabstop = 4
opt.smartindent = true    -- Auto-indent new lines

-- ==========================================
-- 2. UI & VISUALS
-- ==========================================
opt.number = true         -- Show absolute line number on the current line
opt.relativenumber = true -- Show relative numbers on other lines (great for jumping!)
opt.termguicolors = true  -- Enable 24-bit RGB colors (Required for Catppuccin)
opt.signcolumn = "yes"    -- Always show the left column (prevents text shifting when errors pop up)
opt.wrap = false          -- Don't wrap long lines automatically
opt.scrolloff = 8         -- Keep 8 lines above/below the cursor when scrolling
opt.showmode = false

-- ==========================================
-- 3. SEARCH & BEHAVIOR
-- ==========================================
opt.ignorecase = true     -- Ignore case when searching
opt.smartcase = true      -- ...unless you type a capital letter
opt.updatetime = 250      -- Faster completion and UI updates (default is 4000ms)
opt.mouse = "a"           -- Enable mouse support (clicking, scrolling)

-- ==========================================
-- 4. SYSTEM INTEGRATION
-- ==========================================
-- This ensures Neovim shares the exact same clipboard as Niri / wl-clipboard
opt.clipboard = "unnamedplus" 
opt.undofile = true       -- Save undo history even after you close the file!
