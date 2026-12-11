-- LSP via the native vim.lsp.config API (nvim 0.11+).
-- nvim-lspconfig provides the per-server defaults; mason-lspconfig installs
-- servers and auto-enables them. Completion capabilities come from blink.cmp.
return {
    'neovim/nvim-lspconfig',
    dependencies = {
        'mason-org/mason.nvim',
        'mason-org/mason-lspconfig.nvim',
        'saghen/blink.cmp',
        -- Razor syntax
        'jlcrochet/vim-razor',
        {
            'folke/trouble.nvim',
            opts = {},
            cmd = 'Trouble',
            keys = {
                { '<leader>xx', '<cmd>Trouble diagnostics toggle<cr>',                desc = 'Diagnostics (Trouble)' },
                { '<leader>xX', '<cmd>Trouble diagnostics toggle filter.buf=0<cr>',   desc = 'Buffer Diagnostics (Trouble)' },
                { '<leader>cs', '<cmd>Trouble symbols toggle focus=false<cr>',        desc = 'Symbols (Trouble)' },
                { '<leader>cl', '<cmd>Trouble lsp toggle focus=false win.position=right<cr>', desc = 'LSP Definitions / references / ... (Trouble)' },
                { '<leader>xL', '<cmd>Trouble loclist toggle<cr>',                    desc = 'Location List (Trouble)' },
                { '<leader>xQ', '<cmd>Trouble qflist toggle<cr>',                     desc = 'Quickfix List (Trouble)' },
            },
        },
    },
    config = function()
        -- Filetypes
        vim.filetype.add({ extension = { cshtml = 'razor' } })

        -- NOTE: format-on-save lives in formatter.lua (conform), not here,
        -- so saving never runs multiple formatters at once.

        -- Floating window styling
        vim.o.winborder = 'rounded'

        -- Diagnostics UI
        vim.diagnostic.config({
            virtual_text = true,
            severity_sort = true,
            float = { style = 'minimal', border = 'rounded', header = '', prefix = '' },
            signs = {
                text = {
                    [vim.diagnostic.severity.ERROR] = '✘',
                    [vim.diagnostic.severity.WARN] = '▲',
                    [vim.diagnostic.severity.HINT] = '⚑',
                    [vim.diagnostic.severity.INFO] = '»',
                },
            },
        })

        -- Completion capabilities for every server
        vim.lsp.config('*', {
            capabilities = require('blink.cmp').get_lsp_capabilities(),
        })

        -- Per-server overrides
        vim.lsp.config('html', {
            filetypes = { 'html', 'razor' },
        })
        vim.lsp.config('angularls', {
            root_markers = { 'angular.json', 'project.json' },
            workspace_required = true, -- don't attach to TS files outside Angular/Nx projects
        })
        vim.lsp.config('lua_ls', {
            settings = {
                Lua = {
                    runtime = { version = 'LuaJIT' },
                    diagnostics = { globals = { 'vim' } },
                    workspace = { library = { vim.env.VIMRUNTIME } },
                },
            },
        })

        -- Keymaps for LSP
        vim.api.nvim_create_autocmd('LspAttach', {
            callback = function(event)
                local function map(mode, lhs, rhs, desc)
                    vim.keymap.set(mode, lhs, rhs, { buffer = event.buf, desc = desc })
                end
                map('n', 'K', vim.lsp.buf.hover, 'LSP hover docs')
                map('n', 'gd', vim.lsp.buf.definition, 'Goto definition')
                map('n', 'gD', vim.lsp.buf.declaration, 'Goto declaration')
                map('n', 'gi', vim.lsp.buf.implementation, 'Goto implementation')
                map('n', 'go', vim.lsp.buf.type_definition, 'Goto type definition')
                map('n', 'gr', vim.lsp.buf.references, 'List references')
                map('n', 'gs', vim.lsp.buf.signature_help, 'Signature help')
                map('n', 'gl', vim.diagnostic.open_float, 'Line diagnostics')
                map('n', '<F2>', vim.lsp.buf.rename, 'Rename symbol')
                map({ 'n', 'x' }, '<F3>', function() vim.lsp.buf.format({ async = true }) end, 'LSP format')
                map('n', '<F4>', vim.lsp.buf.code_action, 'Code action')
            end,
        })

        require('mason').setup({
            registries = {
                'github:mason-org/mason-registry',
                'github:Crashdummyy/mason-registry', -- roslyn + rzls (C#/Razor)
            },
        })
        -- v2: installs the servers and auto-enables them (vim.lsp.enable)
        require('mason-lspconfig').setup({
            ensure_installed = {
                'lua_ls', 'intelephense', 'ts_ls', 'eslint', 'angularls',
                'pyright', 'clangd', 'html', 'cssls', 'jsonls', 'yamlls', 'lemminx',
            },
        })
    end,
}
