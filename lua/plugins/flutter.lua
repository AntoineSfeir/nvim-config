return {
    "nvim-flutter/flutter-tools.nvim",
    ft = { "dart" },
    dependencies = {
        "nvim-lua/plenary.nvim",
        "stevearc/dressing.nvim", -- nicer device picker UI
    },
    config = function()
        require("flutter-tools").setup({
            ui = { border = "rounded" },
            decorations = {
                statusline = { app_version = true, device = true, project_config = true },
            },
            lsp = {
                color = { enabled = true, background = true },
                capabilities = require("cmp_nvim_lsp").default_capabilities(),
                settings = {
                    showTodos = true,
                    completeFunctionCalls = true,
                    renameFilesWithClasses = "prompt",
                },
            },
            debugger = {
                enabled = true,
                run_via_dap = true,
            },
            dev_log = { enabled = true, open_cmd = "tabedit" },
            widget_guides = { enabled = true },
        })

        vim.keymap.set("n", "<leader>Fr", "<cmd>FlutterRun<cr>", { desc = "Flutter run" })
        vim.keymap.set("n", "<leader>FR", "<cmd>FlutterRestart<cr>", { desc = "Flutter restart" })
        vim.keymap.set("n", "<leader>Fq", "<cmd>FlutterQuit<cr>", { desc = "Flutter quit" })
        vim.keymap.set("n", "<leader>Fd", "<cmd>FlutterDevices<cr>", { desc = "Flutter devices" })
        vim.keymap.set("n", "<leader>Fe", "<cmd>FlutterEmulators<cr>", { desc = "Flutter emulators" })
        vim.keymap.set("n", "<leader>Fo", "<cmd>FlutterOutlineToggle<cr>", { desc = "Flutter outline" })
        vim.keymap.set("n", "<leader>Fl", "<cmd>FlutterLogClear<cr>", { desc = "Flutter clear logs" })
    end,
}
