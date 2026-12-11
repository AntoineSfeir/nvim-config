return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        preset = "modern",
        win = { border = "rounded" },
        spec = {
            { "<leader>f", group = "find" },
            { "<leader>b", group = "buffer" },
            { "<leader>q", group = "session" },
            { "<leader>d", group = "debug" },
            { "<leader>h", group = "git hunk" },
            { "<leader>g", group = "git" },
            { "<leader>t", group = "terminal/toggle" },
            { "<leader>x", group = "trouble" },
            { "<leader>c", group = "code/cd" },
            { "<leader>r", group = "reload/refactor" },
            { "<leader>C", group = "claude" },
            { "<leader>F", group = "flutter" },
            { "<leader>m", group = "markdown" },
        },
    },
    keys = {
        {
            "<leader>?",
            function() require("which-key").show({ global = false }) end,
            desc = "Buffer keymaps (which-key)",
        },
    },
}
