local status_ok, configs = pcall(require, "nvim-treesitter.configs")
if not status_ok then
    return
end

configs.setup({
    -- IMPORTANT: Leave these empty/false because Nix manages the parsers!
    ensure_installed = {}, 
    auto_install = false,
    sync_install = false,

    highlight = {
        enable = true,
        -- Disable standard vim regex highlighting for better performance
        additional_vim_regex_highlighting = false, 
    },
    
    indent = { 
        enable = true,
    },
})
