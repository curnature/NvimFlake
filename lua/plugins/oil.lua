local status_ok, oil = pcall(require, "oil")
if not status_ok then
    return
end

oil.setup({
    -- Oil will take over directory buffers (e.g., `nvim .` or `e .`)
    default_file_explorer = true,
    
    -- Customize the columns
    columns = {
        "icon",
        -- "permissions",
        -- "size",
        -- "mtime",
    },
    
    -- Send deleted files to the trash instead of permanently deleting them
    delete_to_trash = true,
    
    -- Show hidden files by default
    view_options = {
        show_hidden = true,
        natural_order = true,
    },
    
    -- Optional: Floating window instead of taking up the whole screen
    float = {
        padding = 2,
        max_width = 0,
        max_height = 0,
        border = "rounded",
        win_options = {
            winblend = 0,
        },
    },
})
