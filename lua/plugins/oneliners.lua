return {
    --    {
    --        "christoomy/vim-tmux-navigator",
    --        lazy = false
    --    },
    {
        "goolord/alpha-nvim",
        dependencies = { 'echasnovski/mini.icons' },
        -- dependencies = { 'nvim-tree/nvim-web-devicons' },
        config = function()
            local startify = require("alpha.themes.theta")
            -- available: devicons, mini, default is mini
            -- if provider not loaded and enabled is true, it will try to use another provider
            startify.file_icons.provider = "devicons"
            require("alpha").setup(
                startify.config
            )
        end,
    },
    { -- This helps with ssh tunneling and copying to the clipboard
        'ojroques/vim-oscyank',
    },
    {
        -- Git plugin
        'tpope/vim-fugitive',
    },
    {
        -- Show CSS Colors
        'brenoprata10/nvim-highlight-colors',
        config = function()
            require('nvim-highlight-colors').setup({})
        end
    },
    -- File Explorer
    -- {
    --     "nvim-tree/nvim-tree.lua",
    --     config = function()
    --         require("nvim-tree").setup()
    --     end,
    -- },
}
