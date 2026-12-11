return {
  {
    'stevearc/oil.nvim',
    dependencies = { 'nvim-tree/nvim-web-devicons' },

    config = function()
      require('oil').setup({
        default_file_explorer = true,
        columns = { 'icon' },

        view_options = {
          show_hidden = true,
        },

        -- Netrw-style keymaps + Oil defaults
        keymaps = {
          -- Default Oil keymaps (copied from README)
          ["g?"] = { "actions.show_help", mode = "n" },
          ["<CR>"] = "actions.select",
          ["<C-s>"] = { "actions.select", opts = { vertical = true } },
          ["<C-h>"] = { "actions.select", opts = { horizontal = true } },
          ["<C-t>"] = { "actions.select", opts = { tab = true } },
          ["<C-p>"] = "actions.preview",
          ["<C-c>"] = { "actions.close", mode = "n" },
          ["<C-l>"] = "actions.refresh",
          ["-"] = { "actions.parent", mode = "n" },
          ["_"] = { "actions.open_cwd", mode = "n" },
          ["`"] = { "actions.cd", mode = "n" },
          ["~"] = { "actions.cd", opts = { scope = "tab" }, mode = "n" },
          ["gs"] = { "actions.change_sort", mode = "n" },
          ["gx"] = "actions.open_external",
          ["g."] = { "actions.toggle_hidden", mode = "n" },
          ["g\\"] = { "actions.toggle_trash", mode = "n" },

          -- ✅ Netrw-style create file: `%`
          ["%"] = {
            desc = "Create file (netrw-style)",
            mode = "n",
            callback = function()
              local line = vim.api.nvim_win_get_cursor(0)[1]
              -- insert empty line *after* current line
              vim.api.nvim_buf_set_lines(0, line, line, false, { "" })
              -- move cursor to new line, column 0
              vim.api.nvim_win_set_cursor(0, { line + 1, 0 })
              -- start typing the filename
              vim.cmd("startinsert")
            end,
          },

          -- ✅ Netrw-style create dir: `d`
          ["d"] = {
            desc = "Create directory (netrw-style)",
            mode = "n",
            callback = function()
              local line = vim.api.nvim_win_get_cursor(0)[1]
              -- insert line that already has "/" so typing makes "dirname/"
              vim.api.nvim_buf_set_lines(0, line, line, false, { "/" })
              vim.api.nvim_win_set_cursor(0, { line + 1, 0 })
              vim.cmd("startinsert")
            end,
          },
        },

        -- We’re providing a full keymap table, so we don’t need defaults merged
        use_default_keymaps = false,
      })

      -- Floating window toggle
      vim.keymap.set("n", "<leader>cd", require("oil").toggle_float, {
        desc = "Oil: Toggle floating file explorer",
      })
      vim.keymap.set("n", "<leader>e", require("oil").toggle_float, {
        desc = "File [e]xplorer (floating)",
      })
      -- Open the current file's directory in the current window
      vim.keymap.set("n", "-", "<cmd>Oil<cr>", { desc = "Open parent directory (Oil)" })
    end,
  },
}
