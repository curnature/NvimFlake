local status_cmp, cmp = pcall(require, "cmp")
local status_luasnip, luasnip = pcall(require, "luasnip")

if not status_cmp or not status_luasnip then
    return
end

cmp.setup({
    -- Tell CMP to use LuaSnip to expand snippet text
    snippet = {
        expand = function(args)
            luasnip.lsp_expand(args.body)
        end,
    },
    
    -- Make the popup menu look clean with rounded borders
    window = {
        completion = cmp.config.window.bordered(),
        documentation = cmp.config.window.bordered(),
    },
    
    -- Keyboard shortcuts for the dropdown menu
    mapping = cmp.mapping.preset.insert({
        ["<C-k>"] = cmp.mapping.select_prev_item(), -- Previous item
        ["<C-j>"] = cmp.mapping.select_next_item(), -- Next item
        ["<Up>"] = cmp.mapping.select_prev_item(),
        ["<Down>"] = cmp.mapping.select_next_item(),
        ["<C-b>"] = cmp.mapping.scroll_docs(-4),    -- Scroll docs up
        ["<C-f>"] = cmp.mapping.scroll_docs(4),     -- Scroll docs down
        ["<C-Space>"] = cmp.mapping.complete(),     -- Manually trigger completion
        ["<C-e>"] = cmp.mapping.abort(),            -- Close menu without choosing
        ["<CR>"] = cmp.mapping.confirm({ select = false }), -- Enter to confirm
    }),
    
    -- Where should CMP get its suggestions from? (Order matters!)
    sources = cmp.config.sources({
        { name = "nvim_lsp" }, -- 1st Priority: Language Server Intelligence
        { name = "luasnip" },  -- 2nd Priority: Snippets
    }),
})
