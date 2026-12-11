-- Editing quality-of-life: autopairs, surround, project search/replace,
-- TODO highlighting, indent guides.
return {
    { -- Auto-close brackets/quotes
        'windwp/nvim-autopairs',
        event = 'InsertEnter',
        opts = {},
    },

    { -- ys" add / cs"' change / ds( delete surrounding pairs
        'kylechui/nvim-surround',
        version = '*',
        event = 'VeryLazy',
        opts = {},
    },

    { -- Live project-wide search & replace (ripgrep-powered, with preview)
        'MagicDuck/grug-far.nvim',
        cmd = 'GrugFar',
        opts = {},
        keys = {
            { '<leader>S', '<cmd>GrugFar<cr>', desc = 'Search & replace in project' },
            {
                '<leader>S',
                function() require('grug-far').with_visual_selection() end,
                mode = 'v',
                desc = 'Search & replace selection',
            },
        },
    },

    { -- Highlight and search TODO / FIXME / HACK / NOTE comments
        'folke/todo-comments.nvim',
        event = { 'BufReadPre', 'BufNewFile' },
        dependencies = { 'nvim-lua/plenary.nvim' },
        opts = {},
        keys = {
            { ']t',         function() require('todo-comments').jump_next() end, desc = 'Next todo comment' },
            { '[t',         function() require('todo-comments').jump_prev() end, desc = 'Prev todo comment' },
            { '<leader>ft', '<cmd>TodoTelescope<cr>',                            desc = 'Find TODOs' },
        },
    },

    { -- Indent guides
        'lukas-reineke/indent-blankline.nvim',
        main = 'ibl',
        event = { 'BufReadPre', 'BufNewFile' },
        opts = {
            indent = { char = '▏' },
            scope = { show_start = false, show_end = false },
        },
    },
}
