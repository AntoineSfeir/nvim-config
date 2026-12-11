-- Treesitter text objects (main branch, matching treesitter.lua).
-- dif = delete inside function, vac = select around class, ]f next function…
-- NOTE: ]C/[C for classes because ]c/[c is git-hunk navigation (gitsigns).
return {
    'nvim-treesitter/nvim-treesitter-textobjects',
    branch = 'main',
    event = { 'BufReadPre', 'BufNewFile' },
    dependencies = { 'nvim-treesitter/nvim-treesitter' },
    config = function()
        require('nvim-treesitter-textobjects').setup({
            select = { lookahead = true },
            move = { set_jumps = true },
        })

        local sel = require('nvim-treesitter-textobjects.select')
        local function s(key, query, desc)
            vim.keymap.set({ 'x', 'o' }, key, function()
                sel.select_textobject(query, 'textobjects')
            end, { desc = desc })
        end
        s('af', '@function.outer', 'around function')
        s('if', '@function.inner', 'inside function')
        s('aC', '@class.outer', 'around class')
        s('iC', '@class.inner', 'inside class')
        s('aa', '@parameter.outer', 'around argument')
        s('ia', '@parameter.inner', 'inside argument')

        local move = require('nvim-treesitter-textobjects.move')
        local function m(key, fn, query, desc)
            vim.keymap.set({ 'n', 'x', 'o' }, key, function()
                move[fn](query, 'textobjects')
            end, { desc = desc })
        end
        m(']f', 'goto_next_start', '@function.outer', 'Next function')
        m('[f', 'goto_previous_start', '@function.outer', 'Prev function')
        m(']C', 'goto_next_start', '@class.outer', 'Next class')
        m('[C', 'goto_previous_start', '@class.outer', 'Prev class')
    end,
}
