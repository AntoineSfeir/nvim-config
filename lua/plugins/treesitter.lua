return {
    'nvim-treesitter/nvim-treesitter',
    build = ":TSUpdate",
    config = function()
        local configs = require("nvim-treesitter.configs")
        configs.setup({
            highlight = {
                enable = true,
            },
            indent = { enable = true },
            ensure_installed = {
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
            },
            auto_install = false,
        })
    end
}
