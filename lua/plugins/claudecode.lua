return {
    "coder/claudecode.nvim",
    dependencies = { "folke/snacks.nvim" },
    config = true,
    keys = {
        { "<leader>C",  nil,                              desc = "Claude" },
        { "<leader>Cc", "<cmd>ClaudeCode<cr>",            desc = "Toggle Claude" },
        { "<leader>Cf", "<cmd>ClaudeCodeFocus<cr>",       desc = "Focus Claude" },
        { "<leader>Cm", "<cmd>ClaudeCodeSelectModel<cr>", desc = "Select Claude model" },
        { "<leader>Cb", "<cmd>ClaudeCodeAdd %<cr>",       desc = "Add current buffer to context" },
        { "<leader>Cs", "<cmd>ClaudeCodeSend<cr>",        mode = "v",                              desc = "Send selection" },
        {
            "<leader>Cs",
            "<cmd>ClaudeCodeTreeAdd<cr>",
            desc = "Add file from explorer",
            ft = { "oil", "NvimTree" },
        },
        { "<leader>Ca", "<cmd>ClaudeCodeDiffAccept<cr>", desc = "Accept proposed diff" },
        { "<leader>Cd", "<cmd>ClaudeCodeDiffDeny<cr>",   desc = "Reject proposed diff" },
        { "<leader>Cx", "<cmd>ClaudeCodeStatus<cr>",     desc = "Claude connection status" },
    },
}
