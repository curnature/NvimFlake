-- ==========================================
-- 1. Lualine (The Status Bar)
-- ==========================================
local status_lualine, lualine = pcall(require, "lualine")
if status_lualine then
    lualine.setup({
        options = {
            theme = "catppuccin", -- Matches our theme file!
            globalstatus = true,  -- One single bar at the bottom for all splits
            component_separators = { left = '│', right = '│'},
            section_separators = { left = '', right = ''},
            disabled_filetypes = {
                statusline = {},
                winbar = {},
            },
            ignore_focus = {},
            always_divide_middle = true,
        },
        sections = {
            lualine_a = {'mode'},
            lualine_b = {'branch', 'diff', 'diagnostics'},
            lualine_c = {'filename'},
            lualine_x = {'encoding', 'fileformat', 'filetype'},
            lualine_y = {'progress'},
            lualine_z = {'location'}
        },
    })
end

-- ==========================================
-- 2. Which-Key (The Cheat Sheet)
-- ==========================================
local status_wk, wk = pcall(require, "which-key")
if status_wk then
    wk.setup({
        -- The default settings are excellent, but we can group our menus to make them look nice
    })
    
    -- Tell Which-Key what our shortcut prefixes mean
    wk.add({
        { "<leader>f", group = "Find (Telescope)" },
        { "<leader>g", group = "Git" },
        { "<leader>s", group = "Split Window" },
    })
end

-- ==========================================
-- 3. Gitsigns (Git Integration)
-- ==========================================
local status_gitsigns, gitsigns = pcall(require, "gitsigns")
if status_gitsigns then
    gitsigns.setup({
        signs = {
            add          = { text = '│' },
            change       = { text = '│' },
            delete       = { text = '_' },
            topdelete    = { text = '‾' },
            changedelete = { text = '~' },
            untracked    = { text = '┆' },
        },
        signcolumn = true,  -- Toggle with `:Gitsigns toggle_signs`
        numhl      = false, -- Toggle with `:Gitsigns toggle_numhl`
        linehl     = false, -- Toggle with `:Gitsigns toggle_linehl`
        word_diff  = false, -- Toggle with `:Gitsigns toggle_word_diff`
        watch_gitdir = {
            follow_files = true
        },
        auto_attach = true,
        attach_to_untracked = false,
        current_line_blame = false, -- Toggle with `:Gitsigns toggle_current_line_blame`
        current_line_blame_opts = {
            virt_text = true,
            virt_text_pos = 'eol', -- 'eol' | 'overlay' | 'right_align'
            delay = 1000,
            ignore_whitespace = false,
            virt_text_priority = 100,
        },
        current_line_blame_formatter = '<author>, <author_time:%Y-%m-%d> - <summary>',
        sign_priority = 6,
        update_debounce = 100,
        status_formatter = nil, -- Use default
        max_file_length = 40000, -- Disable if file is longer than this (in lines)
        preview_config = {
            -- Options passed to nvim_open_win
            border = 'single',
            style = 'minimal',
            relative = 'cursor',
            row = 0,
            col = 1
        },
    })
end
