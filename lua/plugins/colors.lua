return {
    {
        "folke/tokyonight.nvim",
        priority = 1000,
        config = function()
            require("tokyonight").setup({
                -- Built-in transparency: keeps all fg colors intact
                -- (manual `nvim_set_hl(0, "Normal", { bg = "none" })` wipes them)
                transparent = true,
                styles = {
                    sidebars = "transparent",
                    floats = "transparent",
                },
            })
            vim.cmd.colorscheme("tokyonight")
        end,
    },
}
