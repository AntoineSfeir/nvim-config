-- Completion: blink.cmp (replaces nvim-cmp + LuaSnip).
-- <Tab>/<S-Tab> cycle, <CR> confirms, <C-e> dismisses — same muscle memory
-- as the old cmp setup. Snippets come from friendly-snippets.
return {
    'saghen/blink.cmp',
    version = '1.*', -- use prebuilt fuzzy-matcher binary
    dependencies = { 'rafamadriz/friendly-snippets' },
    opts = {
        keymap = {
            preset = 'enter', -- <CR> accept, <C-e> hide, <C-space> open docs
            ['<Tab>'] = { 'select_next', 'snippet_forward', 'fallback' },
            ['<S-Tab>'] = { 'select_prev', 'snippet_backward', 'fallback' },
        },
        completion = {
            menu = { border = 'rounded' },
            documentation = { auto_show = true, window = { border = 'rounded' } },
        },
        signature = { enabled = true, window = { border = 'rounded' } },
        sources = {
            default = { 'lsp', 'path', 'snippets', 'buffer' },
        },
        fuzzy = { implementation = 'prefer_rust_with_warning' },
    },
}
