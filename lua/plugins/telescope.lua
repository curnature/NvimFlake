local status_ok, telescope = pcall(require, "telescope")
if not status_ok then
    return
end

telescope.setup({
    defaults = {
        prompt_prefix = "🔍 ",
        selection_caret = "❯ ",
        path_display = { "smart" },
        
        -- Keeps Telescope looking clean and centered
        layout_strategy = "horizontal",
        layout_config = {
            horizontal = {
                prompt_position = "top",
                preview_width = 0.55,
                results_width = 0.8,
            },
            width = 0.87,
            height = 0.80,
            preview_cutoff = 120,
        },
        sorting_strategy = "ascending",
        
        -- Ignore files you don't care about when searching
        file_ignore_patterns = {
            ".git/",
            "node_modules",
            "build/",
            "__pycache__/",
        },
    },
    pickers = {
        find_files = {
            hidden = true, -- Allows you to search for hidden dotfiles like .gitignore
        },
    },
})
