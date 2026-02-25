-- ==========================================
-- 1. LSP Shortcuts (Only load when an LSP connects)
-- ==========================================
vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('UserLspConfig', {}),
    callback = function(ev)
        local opts = { buffer = ev.buf }
        local keymap = vim.keymap
        
        -- The community standard LSP shortcuts
        keymap.set('n', 'gD', vim.lsp.buf.declaration, opts)            -- Go to Declaration
        keymap.set('n', 'gd', vim.lsp.buf.definition, opts)             -- Go to Definition
        keymap.set('n', 'K', vim.lsp.buf.hover, opts)                   -- Hover Documentation
        keymap.set('n', 'gi', vim.lsp.buf.implementation, opts)         -- Go to Implementation
        keymap.set('n', 'gr', require('telescope.builtin').lsp_references, opts) -- Show References
        keymap.set('n', '<leader>rn', vim.lsp.buf.rename, opts)         -- Rename variable everywhere
        keymap.set('n', '<leader>ca', vim.lsp.buf.code_action, opts)    -- Code Actions (Quick fixes)
        keymap.set('n', '<leader>d', vim.diagnostic.open_float, opts)   -- Show error details in popup
    end,
})

-- ==========================================
-- 2. Autocompletion Capabilities
-- ==========================================
local capabilities = vim.lsp.protocol.make_client_capabilities()
local status_cmp_lsp, cmp_nvim_lsp = pcall(require, "cmp_nvim_lsp")
if status_cmp_lsp then
    capabilities = cmp_nvim_lsp.default_capabilities(capabilities)
end

-- ==========================================
-- 3. The New Neovim 0.11+ Server Setup
-- ==========================================
local servers = { "nil_ls", "pyright", "fortls" }

for _, server in ipairs(servers) do
    -- Merge our CMP capabilities into the default config
    vim.lsp.config(server, {
        capabilities = capabilities,
    })
    
    -- Tell Neovim to natively enable the server
    vim.lsp.enable(server)
end
