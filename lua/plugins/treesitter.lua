-- nvim-treesitter (main branch rewrite).
-- Parsers are installed with :TSInstall / auto-installed below; highlighting
-- and indentation are enabled per buffer via the FileType autocmd.
local parsers = {
    "c",
    "c_sharp",
    "cpp",
    "lua",
    "vim",
    "vimdoc",
    "query",
    "markdown",
    "markdown_inline",
    "python",
    "tsx",
    "typescript",
    "javascript",
    "php",
    "html",
    "css",
    "json",
    "yaml",
    "xml",
    "bash",
    "dockerfile",
    "dart",
}

return {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main',
    build = ':TSUpdate',
    lazy = false,
    config = function()
        -- Install any missing parsers (no-op for ones already installed)
        require('nvim-treesitter').install(parsers)

        vim.api.nvim_create_autocmd('FileType', {
            group = vim.api.nvim_create_augroup('treesitter.start', {}),
            callback = function(ev)
                -- Start highlighting if a parser exists for this filetype
                if pcall(vim.treesitter.start, ev.buf) then
                    vim.bo[ev.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                end
            end,
        })
    end,
}
