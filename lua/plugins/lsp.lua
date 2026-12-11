return {
    'neovim/nvim-lspconfig',
    dependencies = {
        'williamboman/mason.nvim',
        'williamboman/mason-lspconfig.nvim',
        -- Autocompletion
        'hrsh7th/nvim-cmp',
        'hrsh7th/cmp-buffer',
        'hrsh7th/cmp-path',
        'hrsh7th/cmp-cmdline',
        'saadparwaiz1/cmp_luasnip',
        'hrsh7th/cmp-nvim-lsp',
        'hrsh7th/cmp-nvim-lua',
        -- Snippets
        'L3MON4D3/LuaSnip',
        'rafamadriz/friendly-snippets',
        -- Razor syntax
        'jlcrochet/vim-razor',
        {
            'folke/trouble.nvim',
            opts = {}, -- optional, for default settings
            cmd = 'Trouble',
            keys = {
                {
                    '<leader>xx',
                    '<cmd>Trouble diagnostics toggle<cr>',
                    desc = 'Diagnostics (Trouble)',
                },
                {
                    '<leader>xX',
                    '<cmd>Trouble diagnostics toggle filter.buf=0<cr>',
                    desc = 'Buffer Diagnostics (Trouble)',
                },
                {
                    '<leader>cs',
                    '<cmd>Trouble symbols toggle focus=false<cr>',
                    desc = 'Symbols (Trouble)',
                },
                {
                    '<leader>cl',
                    '<cmd>Trouble lsp toggle focus=false win.position=right<cr>',
                    desc = 'LSP Definitions / references / ... (Trouble)',
                },
                {
                    '<leader>xL',
                    '<cmd>Trouble loclist toggle<cr>',
                    desc = 'Location List (Trouble)',
                },
                {
                    '<leader>xQ',
                    '<cmd>Trouble qflist toggle<cr>',
                    desc = 'Quickfix List (Trouble)',
                },
            },
        },
    },
    config = function()
        -- Filetypes
        vim.filetype.add({ extension = { cshtml = "razor" } })

        -- NOTE: format-on-save lives in formatter.lua (conform), not here,
        -- so saving never runs multiple formatters at once.

        -- Floating window styling (vim.lsp.with was removed in nvim 0.13)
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

        -- Add cmp capabilities
        local capabilities = require('cmp_nvim_lsp').default_capabilities()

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

        require('mason').setup()
        require('mason-lspconfig').setup({
            ensure_installed = {
                "lua_ls", "intelephense", "ts_ls", "eslint", "angularls",
                "pyright", "clangd", "html", "cssls", "jsonls", "yamlls", "lemminx",
            },
            handlers = {
                -- Default handler
                function(server_name)
                    require('lspconfig')[server_name].setup({
                        capabilities = capabilities,
                    })
                end,

                -- Razor/HTML override
                html = function()
                    require('lspconfig').html.setup({
                        filetypes = { "html", "razor" },
                        capabilities = capabilities,
                    })
                end,

                -- Angular override
                angularls = function()
                    local root_pattern = require('lspconfig').util.root_pattern
                    require('lspconfig').angularls.setup({
                        cmd = { "ngserver", "--stdio" },
                        filetypes = { "typescript", "html", "typescriptreact", "typescript.tsx" },
                        root_dir = root_pattern('angular.json', 'project.json'),
                        on_new_config = function(new_config, new_root_dir)
                            new_config.cmd = {
                                "ngserver", "--stdio",
                                "--tsProbeLocations", new_root_dir,
                                "--ngProbeLocations", new_root_dir,
                            }
                        end,
                        capabilities = capabilities,
                    })
                end,

                -- Lua handler
                lua_ls = function()
                    require('lspconfig').lua_ls.setup({
                        capabilities = capabilities,
                        settings = {
                            Lua = {
                                runtime = { version = 'LuaJIT' },
                                diagnostics = { globals = { 'vim' } },
                                workspace = { library = { vim.env.VIMRUNTIME } },
                            },
                        },
                    })
                end,
            }
        })

        -- Completion setup
        local cmp = require('cmp')
        require('luasnip.loaders.from_vscode').lazy_load()
        vim.opt.completeopt = { 'menu', 'menuone', 'noselect' }

        cmp.setup({
            preselect = 'item',
            completion = { completeopt = 'menu,menuone,noinsert' },
            window = { documentation = cmp.config.window.bordered() },
            sources = {
                { name = 'path' },
                { name = 'nvim_lsp' },
                { name = 'buffer',  keyword_length = 3 },
                { name = 'luasnip', keyword_length = 2 },
            },
            snippet = {
                expand = function(args)
                    require('luasnip').lsp_expand(args.body)
                end,
            },
            formatting = {
                fields = { 'abbr', 'menu', 'kind' },
                format = function(entry, item)
                    item.menu = ({
                        nvim_lsp = '[LSP]',
                        buffer = '[Buffer]',
                        path = '[Path]',
                        luasnip = '[Snippet]',
                    })[entry.source.name]
                    return item
                end,
            },
            mapping = cmp.mapping.preset.insert({
                ['<CR>'] = cmp.mapping.confirm({ select = false }),
                ['<C-f>'] = cmp.mapping.scroll_docs(5),
                ['<C-u>'] = cmp.mapping.scroll_docs(-5),
                ['<C-e>'] = cmp.mapping(function(fallback)
                    if cmp.visible() then cmp.abort() else cmp.complete() end
                end),
                ['<Tab>'] = cmp.mapping(function(fallback)
                    if cmp.visible() then
                        cmp.select_next_item({ behavior = 'select' })
                    elseif vim.fn.col('.') <= 1 or vim.fn.getline('.'):sub(vim.fn.col('.') - 1, vim.fn.col('.') - 1):match('%s') then
                        fallback()
                    else
                        cmp.complete()
                    end
                end, { 'i', 's' }),
                ['<S-Tab>'] = cmp.mapping.select_prev_item({ behavior = 'select' }),
                ['<C-d>'] = cmp.mapping(function(fallback)
                    local luasnip = require('luasnip')
                    if luasnip.jumpable(1) then luasnip.jump(1) else fallback() end
                end, { 'i', 's' }),
                ['<C-b>'] = cmp.mapping(function(fallback)
                    local luasnip = require('luasnip')
                    if luasnip.jumpable(-1) then luasnip.jump(-1) else fallback() end
                end, { 'i', 's' }),
            }),
        })
    end
}
