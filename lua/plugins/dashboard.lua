-- Start screen: snacks.dashboard (replaces alpha), themed by tokyonight.
return {
    "folke/snacks.nvim",
    priority = 1000,
    lazy = false,
    opts = {
        dashboard = {
            enabled = true,
            preset = {
                header = [[
███╗   ██╗███████╗ ██████╗ ██╗   ██╗██╗███╗   ███╗
████╗  ██║██╔════╝██╔═══██╗██║   ██║██║████╗ ████║
██╔██╗ ██║█████╗  ██║   ██║██║   ██║██║██╔████╔██║
██║╚██╗██║██╔══╝  ██║   ██║╚██╗ ██╔╝██║██║╚██╔╝██║
██║ ╚████║███████╗╚██████╔╝ ╚████╔╝ ██║██║ ╚═╝ ██║
╚═╝  ╚═══╝╚══════╝ ╚═════╝   ╚═══╝  ╚═╝╚═╝     ╚═╝
                 ─── 東京の夜 ───]],
                keys = {
                    { icon = "󰈞 ", key = "f", desc = "Find File", action = ":Telescope find_files" },
                    { icon = "󰝒 ", key = "n", desc = "New File", action = ":ene | startinsert" },
                    { icon = "󰍉 ", key = "g", desc = "Grep Project", action = ":Telescope live_grep" },
                    { icon = "󰁯 ", key = "s", desc = "Restore Session", action = function() require("persistence").load() end },
                    { icon = "󰙅 ", key = "t", desc = "File Tree", action = ":NvimTreeToggle" },
                    { icon = "󰄬 ", key = "T", desc = "Find TODOs", action = ":TodoTelescope" },
                    { icon = "󰊢 ", key = "G", desc = "Lazygit", action = function() require("snacks").lazygit() end },
                    { icon = "󰒓 ", key = "c", desc = "Config", action = ":cd ~/.config/nvim | Telescope find_files" },
                    { icon = "󰒲 ", key = "L", desc = "Lazy", action = ":Lazy" },
                    { icon = "󰏖 ", key = "M", desc = "Mason", action = ":Mason" },
                    { icon = "󰗼 ", key = "q", desc = "Quit", action = ":qa" },
                },
            },
            sections = {
                { section = "header" },
                { section = "keys", gap = 0, padding = 2 },
                { icon = " ", title = "Recent Files", section = "recent_files", cwd = true, indent = 2, padding = 2 },
                { icon = " ", title = "Projects", section = "projects", indent = 2, padding = 2 },
                { section = "startup" },
            },
        },
    },
}
