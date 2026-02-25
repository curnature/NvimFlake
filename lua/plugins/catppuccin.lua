-- Safely load the plugin
local status_ok, catppuccin = pcall(require, "catppuccin")
if not status_ok then
    return
end

catppuccin.setup({
    flavour = "mocha", -- latte, frappe, macchiato, mocha
    transparent_background = true, -- Matches your Kitty/btop transparency
    show_end_of_buffer = false, -- Hides the '~' characters at the end of files
    term_colors = true,
    
    -- Tell Catppuccin to style our specific plugins
    integrations = {
        cmp = true,
        gitsigns = true,
        nvimtree = false,
        treesitter = true,
        telescope = {
            enabled = true,
            -- style = "nvchad", -- "nvchad"/"nvchad_outlined" 
        },
        which_key = true,
        native_lsp = {
            enabled = true,
            virtual_text = {
                errors = { "italic" },
                hints = { "italic" },
                warnings = { "italic" },
                information = { "italic" },
            },
            underlines = {
                errors = { "underline" },
                hints = { "underline" },
                warnings = { "underline" },
                information = { "underline" },
            },
        },
    },
})

-- Actually activate the theme
vim.cmd.colorscheme("catppuccin")
