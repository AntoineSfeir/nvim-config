-- Theme persistence + switcher.
-- The chosen colorscheme is saved to a file and re-applied on startup.
-- Switch with <leader>ft (Telescope picker, live preview) or :Theme <name>.
local M = {}

local store = vim.fn.stdpath("data") .. "/theme"

M.default = "tokyonight"

function M.saved()
    local f = io.open(store, "r")
    if not f then return M.default end
    local name = f:read("*l")
    f:close()
    if name == nil or name == "" then return M.default end
    return name
end

function M.save(name)
    local f = io.open(store, "w")
    if f then
        f:write(name)
        f:close()
    end
end

function M.apply()
    if not pcall(vim.cmd.colorscheme, M.saved()) then
        vim.cmd.colorscheme(M.default)
    end
end

-- Telescope colorscheme picker: live preview while scrolling,
-- persists the choice on <CR>, restores the old theme on <Esc>.
function M.pick()
    require("telescope.builtin").colorscheme({
        enable_preview = true,
        attach_mappings = function(prompt_bufnr)
            local actions = require("telescope.actions")
            local state = require("telescope.actions.state")
            actions.select_default:replace(function()
                local entry = state.get_selected_entry()
                actions.close(prompt_bufnr)
                if entry then
                    vim.cmd.colorscheme(entry.value)
                    M.save(entry.value)
                end
            end)
            return true
        end,
    })
end

function M.setup()
    vim.keymap.set("n", "<leader>ft", M.pick, { desc = "Find theme (persists)" })

    vim.api.nvim_create_user_command("Theme", function(opts)
        if opts.args == "" then
            M.pick()
            return
        end
        local ok = pcall(vim.cmd.colorscheme, opts.args)
        if ok then
            M.save(opts.args)
        else
            vim.notify("No such colorscheme: " .. opts.args, vim.log.levels.ERROR)
        end
    end, {
        nargs = "?",
        complete = function(arg)
            return vim.fn.getcompletion(arg, "color")
        end,
        desc = "Switch colorscheme (persists across restarts)",
    })

    M.apply()
end

return M
