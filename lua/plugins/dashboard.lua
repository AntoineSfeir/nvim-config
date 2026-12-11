-- Start screen: theta theme (keeps the inline "Recent files" list)
-- with a custom header, extended quick links, and startup stats.
return {
    "goolord/alpha-nvim",
    dependencies = { "echasnovski/mini.icons", "nvim-tree/nvim-web-devicons" },
    config = function()
        local theta = require("alpha.themes.theta")
        local dashboard = require("alpha.themes.dashboard")

        theta.file_icons.provider = "devicons"

        -- Header
        theta.header.val = {
            [[       ████ ██████           █████      ██                     ]],
            [[      ███████████             █████                             ]],
            [[      █████████ ███████████████████ ███   ███████████   ]],
            [[     █████████  ███    █████████████ █████ ██████████████   ]],
            [[    █████████ ██████████ █████████ █████ █████ ████ █████   ]],
            [[  ███████████ ███    ███ █████████ █████ █████ ████ █████  ]],
            [[ ██████  █████████████████████ ████ █████ █████ ████ ██████ ]],
            [[]],
            os.date("  %A, %B %d") .. "    " .. os.date("%H:%M"),
        }

        -- Quick links (recent files keep their 0-9 number shortcuts above)
        theta.buttons.val = {
            { type = "text", val = "Quick links", opts = { hl = "SpecialComment", position = "center" } },
            { type = "padding", val = 1 },
            dashboard.button("e", "   New file", "<cmd>ene | startinsert<cr>"),
            dashboard.button("f", "󰈞   Find file", "<cmd>Telescope find_files<cr>"),
            dashboard.button("g", "󰊄   Grep project", "<cmd>Telescope live_grep<cr>"),
            dashboard.button("s", "   Restore session", "<cmd>lua require('persistence').load()<cr>"),
            dashboard.button("t", "   File tree", "<cmd>NvimTreeToggle<cr>"),
            dashboard.button("T", "   Find TODOs", "<cmd>TodoTelescope<cr>"),
            dashboard.button("G", "   Lazygit", "<cmd>lua require('snacks').lazygit()<cr>"),
            dashboard.button("c", "   Config", "<cmd>cd ~/.config/nvim | Telescope find_files<cr>"),
            dashboard.button("L", "󰒲   Lazy", "<cmd>Lazy<cr>"),
            dashboard.button("M", "   Mason", "<cmd>Mason<cr>"),
            dashboard.button("q", "   Quit", "<cmd>qa<cr>"),
        }

        -- Footer: plugin count + startup time
        local footer = {
            type = "text",
            val = "",
            opts = { hl = "AlphaFooter", position = "center" },
        }
        table.insert(theta.config.layout, { type = "padding", val = 1 })
        table.insert(theta.config.layout, footer)

        -- Tokyo Night accents
        vim.api.nvim_set_hl(0, "AlphaHeader", { fg = "#7aa2f7" })
        vim.api.nvim_set_hl(0, "AlphaFooter", { fg = "#565f89", italic = true })
        theta.header.opts.hl = "AlphaHeader"

        require("alpha").setup(theta.config)

        vim.api.nvim_create_autocmd("User", {
            pattern = "LazyVimStarted",
            callback = function()
                local stats = require("lazy").stats()
                local ms = math.floor(stats.startuptime * 100 + 0.5) / 100
                footer.val = "⚡ " .. stats.loaded .. "/" .. stats.count .. " plugins loaded in " .. ms .. "ms"
                pcall(vim.cmd.AlphaRedraw)
            end,
        })
    end,
}
