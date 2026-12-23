-- Colorschemes. All are loaded at startup (they're tiny) so any of them can
-- be switched to at runtime with <leader>ft or :Theme <name> — see
-- lua/config/theme.lua for the picker + persistence.
--
-- Every theme below is configured with a transparent background to match the
-- terminal, like the original tokyonight setup. Variants also work in the
-- picker (e.g. catppuccin-mocha, tokyonight-storm, carbonfox, rose-pine-moon).
--
-- NOTE: the actual `vim.cmd.colorscheme(...)` call happens once in
-- config/theme.lua (the saved theme), not in any plugin below.
return {
    {
        "folke/tokyonight.nvim",
        lazy = false,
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
        end,
    },
    {
        "catppuccin/nvim",
        name = "catppuccin",
        lazy = false,
        priority = 1000,
        config = function()
            require("catppuccin").setup({
                flavour = "mocha", -- latte / frappe / macchiato / mocha
                transparent_background = true,
            })
        end,
    },
    {
        "Mofiqul/dracula.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("dracula").setup({
                transparent_bg = true,
            })
        end,
    },
    {
        "rose-pine/neovim",
        name = "rose-pine",
        lazy = false,
        priority = 1000,
        config = function()
            require("rose-pine").setup({
                variant = "main", -- main / moon / dawn
                styles = { transparency = true },
            })
        end,
    },
    {
        "ellisonleao/gruvbox.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("gruvbox").setup({
                transparent_mode = true,
            })
        end,
    },
    {
        "rebelot/kanagawa.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("kanagawa").setup({
                transparent = true,
                theme = "wave", -- wave / dragon / lotus
            })
        end,
    },
    {
        -- nightfox also ships: carbonfox, duskfox, nordfox, terafox, dawnfox, dayfox
        "EdenEast/nightfox.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("nightfox").setup({
                options = { transparent = true },
            })
        end,
    },
    {
        "navarasu/onedark.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("onedark").setup({
                style = "deep", -- dark / darker / cool / deep / warm / warmer
                transparent = true,
            })
        end,
    },
    {
        "neanias/everforest-nvim",
        name = "everforest",
        lazy = false,
        priority = 1000,
        config = function()
            require("everforest").setup({
                background = "hard",
                transparent_background_level = 2,
            })
        end,
    },
    {
        "gbprod/nord.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            require("nord").setup({
                transparent = true,
            })
        end,
    },
    {
        -- IBM carbon-inspired; no setup() — transparency isn't configurable,
        -- but it looks great on a dark terminal anyway.
        "nyoom-engineering/oxocarbon.nvim",
        lazy = false,
        priority = 1000,
    },
}
