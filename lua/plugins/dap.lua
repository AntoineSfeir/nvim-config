return {
    -- Core DAP
    {
        "mfussenegger/nvim-dap",
        dependencies = {
            "nvim-neotest/nvim-nio",
            "theHamsta/nvim-dap-virtual-text",
        },
        config = function()
            local dap = require("dap")

            vim.fn.sign_define("DapBreakpoint", { text = "●", texthl = "DiagnosticError", linehl = "", numhl = "" })
            vim.fn.sign_define("DapBreakpointCondition",
                { text = "◐", texthl = "DiagnosticWarn", linehl = "", numhl = "" })
            vim.fn.sign_define("DapLogPoint", { text = "◆", texthl = "DiagnosticInfo", linehl = "", numhl = "" })
            vim.fn.sign_define("DapStopped",
                { text = "▶", texthl = "DiagnosticOk", linehl = "Visual", numhl = "DiagnosticOk" })

            vim.keymap.set("n", "<F5>", dap.continue, { desc = "DAP Continue" })
            vim.keymap.set("n", "<F10>", dap.step_over, { desc = "DAP Step Over" })
            vim.keymap.set("n", "<F11>", dap.step_into, { desc = "DAP Step Into" })
            vim.keymap.set("n", "<S-F11>", dap.step_out, { desc = "DAP Step Out" })
            vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "DAP Toggle Breakpoint" })
            vim.keymap.set("n", "<leader>dB", function()
                dap.set_breakpoint(vim.fn.input("Condition: "))
            end, { desc = "DAP Conditional Breakpoint" })
            vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "DAP Open REPL" })
            vim.keymap.set("n", "<leader>dl", dap.run_last, { desc = "DAP Run Last Session" })
            vim.keymap.set("n", "<leader>dc", dap.clear_breakpoints, { desc = "DAP Clear Breakpoints" })

            require("nvim-dap-virtual-text").setup({
                commented = true,
            })
        end,
    },

    -- DAP UI
    {
        "rcarriga/nvim-dap-ui",
        event = "VeryLazy",
        dependencies = { "mfussenegger/nvim-dap", "nvim-neotest/nvim-nio" },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")
            dapui.setup()
            dap.listeners.after.event_initialized["dapui_config"] = function() dapui.open() end
            dap.listeners.before.event_terminated["dapui_config"] = function() dapui.close() end
            dap.listeners.before.event_exited["dapui_config"] = function() dapui.close() end

            vim.keymap.set("n", "<leader>du", dapui.toggle, { desc = "DAP UI Toggle" })
            vim.keymap.set({ "n", "v" }, "<leader>de", dapui.eval, { desc = "DAP Eval expression" })
        end,
    },

    -- Mason bridge: auto-install adapters and wire them up
    {
        "jay-babu/mason-nvim-dap.nvim",
        event = "VeryLazy",
        dependencies = { "williamboman/mason.nvim", "mfussenegger/nvim-dap" },
        opts = {
            ensure_installed = {
                "python",    -- debugpy (Python)
                "codelldb",  -- C / C++ / Rust
                "coreclr",   -- C# / .NET (netcoredbg)
                "js",        -- js-debug-adapter (JS/TS/React)
            },
            automatic_installation = true,
            handlers = {
                function(config)
                    require("mason-nvim-dap").default_setup(config)
                end,

                python = function(config)
                    config.adapters = {
                        type = "executable",
                        command = vim.fn.stdpath("data") .. "/mason/packages/debugpy/venv/bin/python",
                        args = { "-m", "debugpy.adapter" },
                    }
                    config.configurations = {
                        {
                            type = "python",
                            request = "launch",
                            name = "Launch current file",
                            program = "${file}",
                            console = "integratedTerminal",
                        },
                    }
                    require("mason-nvim-dap").default_setup(config)
                end,

                coreclr = function(config)
                    config.adapters = {
                        type = "executable",
                        command = vim.fn.stdpath("data") .. "/mason/packages/netcoredbg/netcoredbg",
                        args = { "--interpreter=vscode" },
                    }
                    config.configurations = {
                        {
                            type = "coreclr",
                            name = "Launch .NET",
                            request = "launch",
                            program = function()
                                return vim.fn.input("Path to dll: ", vim.fn.getcwd() .. "/bin/Debug/", "file")
                            end,
                        },
                    }
                    require("mason-nvim-dap").default_setup(config)
                end,
            },
        },
    },
}
