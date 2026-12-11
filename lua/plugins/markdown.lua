return {
    -- Browser preview, live-updating
    {
        "iamcco/markdown-preview.nvim",
        cmd = { "MarkdownPreviewToggle", "MarkdownPreview", "MarkdownPreviewStop" },
        ft = { "markdown" },
        build = function() vim.fn["mkdp#util#install"]() end,
        init = function()
            vim.g.mkdp_auto_close = 0       -- don't close preview when leaving buffer
            vim.g.mkdp_theme = "dark"       -- match terminal aesthetic
            vim.g.mkdp_filetypes = { "markdown" }
            vim.g.mkdp_port = "8899"        -- fixed port so the URL never changes
            vim.g.mkdp_echo_preview_url = 1

            -- On WSL there's no Linux browser; open the default Windows browser
            -- through interop, and show the URL as a ctrl+clickable fallback.
            _G.MkdpShowUrl = function(url)
                vim.notify("Markdown preview:  " .. url .. "  (ctrl+click to open)", vim.log.levels.INFO)
                vim.fn.jobstart(
                    { "powershell.exe", "-NoProfile", "-Command", "Start-Process '" .. url .. "'" },
                    { detach = true }
                )
            end
            vim.cmd([[
                function! MkdpBrowserFunc(url)
                    call v:lua.MkdpShowUrl(a:url)
                endfunction
            ]])
            vim.g.mkdp_browserfunc = "MkdpBrowserFunc"
        end,
        keys = {
            { "<leader>mp", "<cmd>MarkdownPreview<cr>",       desc = "Markdown preview (browser)",  ft = "markdown" },
            { "<leader>ms", "<cmd>MarkdownPreviewStop<cr>",   desc = "Stop markdown preview",       ft = "markdown" },
            { "<leader>mt", "<cmd>MarkdownPreviewToggle<cr>", desc = "Toggle markdown preview",     ft = "markdown" },
        },
    },

    -- Floating in-nvim preview (requires `glow` CLI: `sudo pacman -S glow`)
    {
        "ellisonleao/glow.nvim",
        cmd = "Glow",
        ft = { "markdown" },
        opts = {
            border = "rounded",
            width = 120,
            height = 100,
            width_ratio = 0.8,
            height_ratio = 0.8,
        },
        keys = {
            { "<leader>mg", "<cmd>Glow<cr>", desc = "Glow markdown preview", ft = "markdown" },
        },
    },
}
