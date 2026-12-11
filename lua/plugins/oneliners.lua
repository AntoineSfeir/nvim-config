return {
    { -- Seamless Ctrl+h/l between nvim splits and tmux panes
        -- (Ctrl+j/k stay quickfix-nav inside nvim; see keybinds.lua)
        "christoomey/vim-tmux-navigator",
        init = function()
            vim.g.tmux_navigator_no_mappings = 1
        end,
        keys = {
            { "<C-h>", "<cmd>TmuxNavigateLeft<cr>",  desc = "Go to left window/pane" },
            { "<C-l>", "<cmd>TmuxNavigateRight<cr>", desc = "Go to right window/pane" },
        },
    },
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
