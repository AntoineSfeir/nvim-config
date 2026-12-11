-- Sidebar file tree (VS Code-style). Oil (oil.lua) still owns quick
-- directory edits (- and <leader>cd); this is the persistent side panel.
return {
    "nvim-tree/nvim-tree.lua",
    dependencies = { "nvim-tree/nvim-web-devicons" },
    keys = {
        { "<leader>e", "<cmd>NvimTreeFindFileToggle<cr>", desc = "File tree sidebar (reveals current file)" },
    },
    opts = {
        -- oil owns directory buffers; don't fight over netrw
        hijack_netrw = false,
        hijack_directories = { enable = false },
        sync_root_with_cwd = true,
        view = { width = 32 },
        renderer = {
            group_empty = true,
        },
        filters = {
            git_ignored = false,
        },
    },
}
