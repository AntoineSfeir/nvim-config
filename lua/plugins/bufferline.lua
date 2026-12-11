-- Buffer tabs along the top (VS Code-style).
return {
    "akinsho/bufferline.nvim",
    version = "*",
    event = "VeryLazy",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
        { "<S-h>",      "<cmd>BufferLineCyclePrev<cr>",  desc = "Prev buffer tab" },
        { "<S-l>",      "<cmd>BufferLineCycleNext<cr>",  desc = "Next buffer tab" },
        { "[b",         "<cmd>BufferLineCyclePrev<cr>",  desc = "Prev buffer tab" },
        { "]b",         "<cmd>BufferLineCycleNext<cr>",  desc = "Next buffer tab" },
        { "<leader>bd", "<cmd>bdelete<cr>",              desc = "Close buffer" },
        { "<leader>bo", "<cmd>BufferLineCloseOthers<cr>", desc = "Close other buffers" },
        { "<leader>bp", "<cmd>BufferLinePick<cr>",       desc = "Pick buffer by letter" },
    },
    opts = {
        options = {
            diagnostics = "nvim_lsp",
            separator_style = "thin",
            offsets = {
                {
                    filetype = "NvimTree",
                    text = " Files",
                    text_align = "left",
                    separator = true,
                },
            },
        },
    },
}
