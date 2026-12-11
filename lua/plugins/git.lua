-- Git UI: diffview for full diffs/history, plus keymaps for the
-- git tools already installed (fugitive, telescope pickers).
return {
    {
        "sindrets/diffview.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
        cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
        opts = {
            enhanced_diff_hl = true, -- better word-level diff highlighting
            view = {
                merge_tool = { layout = "diff3_mixed" },
            },
        },
        keys = {
            -- Toggle: open diff of all uncommitted changes, or close if already open
            {
                "<leader>gd",
                function()
                    local lib = require("diffview.lib")
                    if lib.get_current_view() then
                        vim.cmd("DiffviewClose")
                    else
                        vim.cmd("DiffviewOpen")
                    end
                end,
                desc = "git [d]iff view (toggle)",
            },
            { "<leader>gm", "<cmd>DiffviewOpen origin/HEAD...HEAD<cr>", desc = "git diff against [m]ain" },
            { "<leader>gh", "<cmd>DiffviewFileHistory %<cr>",           desc = "git [h]istory (current file)" },
            { "<leader>gH", "<cmd>DiffviewFileHistory<cr>",             desc = "git [H]istory (repo)" },
            { "<leader>gh", ":'<,'>DiffviewFileHistory<cr>",            mode = "v", desc = "git [h]istory (selection)" },
        },
    },
    {
        -- Keymaps for plugins that are already installed
        "tpope/vim-fugitive",
        keys = {
            { "<leader>gs", "<cmd>Git<cr>",       desc = "git [s]tatus (fugitive)" },
            { "<leader>gB", "<cmd>Git blame<cr>", desc = "git [B]lame (full file)" },
        },
    },
    {
        -- Lazygit in a floating window (snacks is already installed via claudecode)
        "folke/snacks.nvim",
        keys = {
            { "<leader>gg", function() require("snacks").lazygit() end,     desc = "lazy[g]it" },
            { "<leader>gl", function() require("snacks").lazygit.log() end, desc = "git [l]og (lazygit)" },
        },
    },
    {
        "nvim-telescope/telescope.nvim",
        keys = {
            { "<leader>gf", "<cmd>Telescope git_status<cr>",   desc = "git changed [f]iles" },
            { "<leader>gc", "<cmd>Telescope git_commits<cr>",  desc = "git [c]ommits" },
            { "<leader>gC", "<cmd>Telescope git_bcommits<cr>", desc = "git [C]ommits (buffer)" },
            { "<leader>gb", "<cmd>Telescope git_branches<cr>", desc = "git [b]ranches" },
        },
    },
}
