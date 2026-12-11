return {
    "akinsho/toggleterm.nvim",
    version = "*",
    keys = {
        { "<C-\\>",     desc = "Toggle terminal (float)" },
        { "<leader>tt", desc = "Toggle terminal (float)" },
        { "<leader>tv", desc = "Toggle terminal (vertical)" },
        { "<leader>th", desc = "Toggle terminal (horizontal)" },
    },
    config = function()
        require("toggleterm").setup({
            open_mapping = [[<C-\>]],
            direction = "float",
            float_opts = { border = "rounded" },
            shade_terminals = false, -- keep transparent
            start_in_insert = true,
            persist_mode = true,
        })

        vim.keymap.set("n", "<leader>tt", "<cmd>ToggleTerm direction=float<cr>", { desc = "Term: float" })
        vim.keymap.set("n", "<leader>tv", "<cmd>ToggleTerm direction=vertical size=80<cr>", { desc = "Term: vsplit" })
        vim.keymap.set("n", "<leader>th", "<cmd>ToggleTerm direction=horizontal size=15<cr>", { desc = "Term: hsplit" })

        -- Easier escape and window-nav from terminal mode
        vim.api.nvim_create_autocmd("TermOpen", {
            pattern = "term://*toggleterm#*",
            callback = function()
                local opts = { buffer = 0 }
                vim.keymap.set("t", "<esc>", [[<C-\><C-n>]], opts)
                vim.keymap.set("t", "<C-h>", [[<Cmd>wincmd h<CR>]], opts)
                vim.keymap.set("t", "<C-j>", [[<Cmd>wincmd j<CR>]], opts)
                vim.keymap.set("t", "<C-k>", [[<Cmd>wincmd k<CR>]], opts)
                vim.keymap.set("t", "<C-l>", [[<Cmd>wincmd l<CR>]], opts)
            end,
        })
    end,
}
