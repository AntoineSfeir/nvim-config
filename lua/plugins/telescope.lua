return {
    'nvim-telescope/telescope.nvim',
    branch = 'master', -- 0.1.x tags predate the treesitter main-branch API
    dependencies = {
        'nvim-lua/plenary.nvim',
        { 'nvim-telescope/telescope-fzf-native.nvim', build = 'make' },
        'nvim-telescope/telescope-ui-select.nvim',
    },
    config = function()
        local telescope = require('telescope')
        telescope.setup({
            extensions = {
                ['ui-select'] = { require('telescope.themes').get_dropdown() },
            },
        })
        telescope.load_extension('fzf')       -- faster + smarter sorting
        telescope.load_extension('ui-select') -- code actions etc. rendered in telescope

        local builtin = require('telescope.builtin')
        local map = vim.keymap.set
        map('n', '<leader>ff', builtin.find_files, { desc = 'Find files' })
        map('n', '<leader>fg', builtin.live_grep, { desc = 'Live grep' })
        map('n', '<leader>fb', builtin.buffers, { desc = 'Find buffers' })
        map('n', '<leader>fh', builtin.help_tags, { desc = 'Find help' })
        map('n', '<leader>fr', builtin.resume, { desc = 'Resume last search' })
        map('n', '<leader>fo', builtin.oldfiles, { desc = 'Recent files' })
        map('n', '<leader>fd', builtin.diagnostics, { desc = 'Find diagnostics' })
        map('n', '<leader>fk', builtin.keymaps, { desc = 'Find keymaps' })
        map('n', '<leader>fw', builtin.grep_string, { desc = 'Grep word under cursor' })
    end,
}
