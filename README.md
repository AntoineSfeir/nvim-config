# Neovim Config

A minimal, fast, **VS Code-equivalent** Neovim setup focused on multi-language development across C# / .NET, React (JS / TS / TSX), Python, C / C++, Flutter / Dart, PHP, HTML, CSS, XML, and Markdown — without the bloat.

Built around `lazy.nvim`, with full LSP, DAP debugging (breakpoints + inline variable values), refactoring, an integrated terminal, a floating file explorer, AI assistance via Claude Code, and a Tokyonight transparent theme.

---

## Table of contents

1. [Requirements](#requirements)
2. [Installation](#installation)
3. [Project layout](#project-layout)
4. [Vim primer (if you're new)](#vim-primer-if-youre-new)
5. [Core features](#core-features)
6. [Language support matrix](#language-support-matrix)
7. [Keymap reference](#keymap-reference)
8. [Debugging guide](#debugging-guide)
9. [AI assistance (Claude Code)](#ai-assistance-claude-code)
10. [Customization](#customization)
11. [Troubleshooting](#troubleshooting)
12. [Credits](#credits)

---

## Requirements

| Tool              | Why                                          | Install (Arch / WSL)                                     |
| ----------------- | -------------------------------------------- | -------------------------------------------------------- |
| Neovim **≥ 0.10** | LSP / DAP / Treesitter features              | `sudo pacman -S neovim`                                  |
| `git`             | lazy.nvim, treesitter, plugins               | `sudo pacman -S git`                                     |
| `ripgrep` (`rg`)  | Telescope live grep                          | `sudo pacman -S ripgrep`                                 |
| `fd`              | Telescope file finding                       | `sudo pacman -S fd`                                      |
| `gcc` / `make`    | Treesitter parser compilation                | `sudo pacman -S base-devel`                              |
| `unzip`           | Mason: zip-packaged servers (clangd, lemminx)| `sudo pacman -S unzip`                                   |
| `tree-sitter` CLI | Treesitter parser builds (main branch)       | `npm i -g tree-sitter-cli` or `sudo pacman -S tree-sitter-cli` |
| Node.js **≥ 18**  | Many LSPs (ts_ls, pyright, angularls, etc.)  | `sudo pacman -S nodejs npm` (or use nvm)                 |
| Python **≥ 3.10** | debugpy, pyright                             | `sudo pacman -S python python-pip`                       |
| .NET SDK          | Roslyn LSP, C# debugging                     | `sudo pacman -S dotnet-sdk` (or AUR `dotnet-sdk-bin`)    |
| Flutter SDK       | Dart LSP, hot reload, debugging              | AUR: `yay -S flutter` or [docs.flutter.dev](https://docs.flutter.dev/get-started/install/linux) |
| `claude` CLI      | Claude Code integration                      | `npm i -g @anthropic-ai/claude-code`                     |
| `lazygit`         | Full git TUI (`<leader>gg`)                  | `sudo pacman -S lazygit`                                 |
| `glow` (optional) | In-nvim markdown preview                     | `sudo pacman -S glow`                                    |
| A Nerd Font       | Icons in lualine, oil, alpha, trouble        | `sudo pacman -S ttf-jetbrains-mono-nerd` (or any other)  |

---

## Installation

```bash
# 1. Backup any existing config
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null

# 2. Clone this config
git clone git@github.com:AntoineSfeir/nvim-config.git ~/.config/nvim

# 3. First launch — lazy.nvim bootstraps itself and installs plugins
nvim

# 4. Inside nvim, let Mason install LSPs, formatters, and DAP adapters
:Lazy sync
:Mason
```

On first launch you'll see lazy.nvim's install screen. Wait for `q` to be available, then `:Mason` shows everything being installed — give it a few minutes. Restart nvim when done.

---

## Project layout

```
~/.config/nvim
├── init.lua                  # entrypoint — loads the three modules below
├── lazy-lock.json            # pinned plugin versions (commit this)
└── lua/
    ├── config/
    │   ├── options.lua       # vim.opt — tabs, search, undo, splits
    │   ├── keybinds.lua      # global keymaps (no plugin needed)
    │   └── lazy.lua          # lazy.nvim bootstrap + plugin loader
    └── plugins/              # one file per plugin area, auto-imported
        ├── colors.lua        # tokyonight theme + transparency
        ├── lsp.lua           # vim.lsp.config + mason v2 + trouble
        ├── blink.lua         # completion (blink.cmp + friendly-snippets)
        ├── editing.lua       # autopairs, surround, grug-far, todo-comments, indent guides
        ├── textobjects.lua   # treesitter text objects (dif, vac, ]f …)
        ├── sessions.lua      # session restore (persistence.nvim)
        ├── dashboard.lua     # start screen (snacks.dashboard: keys, recent files, projects)
        ├── roslyn.lua        # C# / Razor LSP (Roslyn)
        ├── flutter.lua       # Dart LSP, hot reload, DAP
        ├── dap.lua           # debug adapter protocol + UI + virtual text
        ├── formatter.lua     # conform.nvim — prettier, stylua, black
        ├── treesitter.lua    # syntax parsers
        ├── telescope.lua     # fuzzy finder
        ├── oil.lua           # floating file explorer (edit-as-buffer)
        ├── nvimtree.lua      # sidebar file tree
        ├── bufferline.lua    # buffer tabs along the top
        ├── harpoon.lua       # quick file-marking
        ├── gitsigns.lua      # git gutter + hunks
        ├── git.lua           # diffview, lazygit, fugitive + telescope git keymaps
        ├── toggleterm.lua    # integrated terminal
        ├── whichkey.lua      # keymap popup
        ├── claudecode.lua    # Claude Code integration
        ├── undotree.lua      # undo history visualizer
        ├── markdown.lua      # browser preview (markdown-preview) + glow
        ├── lualine.lua       # statusline
        └── oneliners.lua     # small plugins (fugitive, oscyank, vim-tmux-navigator, etc.)
```

Adding a plugin = add a file under `lua/plugins/`. lazy.nvim auto-discovers it.

---

## Vim primer (if you're new)

| Mode          | How to enter                | Purpose                          |
| ------------- | --------------------------- | -------------------------------- |
| **Normal**    | `<Esc>` (or `<C-c>`)        | Navigate, run commands           |
| **Insert**    | `i` / `a` / `o`             | Type text                        |
| **Visual**    | `v` (char) / `V` (line)     | Select text                      |
| **Command**   | `:`                         | Run Ex commands (`:w`, `:q`)     |
| **Terminal**  | inside a `:terminal` buffer | Talk to a shell                  |

The **leader key** is `<Space>`. So `<leader>ff` means "press space, then f, then f."

**Saving / quitting:**
- `:w` save · `:q` quit · `:wq` save+quit · `:q!` quit without saving
- `<leader>cx` makes the current file executable
- The config **autoformats on save** via Conform (toggle with `<leader>tf`); manual format is `<leader>l`.

**Common operators:**
- `d` delete · `c` change · `y` yank · `p` paste
- Combine with motions: `dw` delete word, `ci"` change inside quotes, `yip` yank inside paragraph

---

## Core features

### LSP (autocomplete, hover, go-to-def, rename, code actions)

Every language is wired through `nvim-lspconfig` and managed by `mason.nvim`.

- **Hover docs:** `K`
- **Go to definition:** `gd` · **declaration:** `gD` · **implementation:** `gi` · **type def:** `go` · **references:** `gr`
- **Signature help:** `gs` (also auto-shows while typing function args)
- **Diagnostic float:** `gl`
- **Rename symbol:** `<F2>` (project-wide)
- **Format file:** `<F3>` (LSP) or `<leader>l` (Conform fallback)
- **Code action:** `<F4>` (quick fixes, refactors, imports)

Completion (blink.cmp): as you type, suggestions appear. `<Tab>` cycle next, `<S-Tab>` prev, `<CR>` confirm, `<C-e>` dismiss, `<C-f>` / `<C-b>` scroll docs. Snippets expand with `<Tab>` too.

### Diagnostics — Trouble

| Map           | Action                            |
| ------------- | --------------------------------- |
| `<leader>xx`  | Workspace diagnostics             |
| `<leader>xX`  | Current buffer diagnostics        |
| `<leader>cs`  | Document symbols                  |
| `<leader>cl`  | LSP definitions / references view |
| `<leader>xL`  | Location list                     |
| `<leader>xQ`  | Quickfix list                     |

### File explorers — sidebar tree + Oil

Two explorers for two jobs:

**Sidebar tree (nvim-tree)** — `<leader>e` toggles a VS Code-style side panel, revealed at the current file. Inside: `<CR>` open, `a` create, `r` rename, `d` delete, `x`/`c`/`p` cut/copy/paste, `R` refresh, `g?` all keymaps.

**Oil (floating, edit-as-buffer)** — `<leader>cd` toggles a floating directory listing; `-` opens the current file's directory in the current window. **It's a regular buffer** — you edit filenames like text. Save the buffer to apply the changes.

### Buffer tabs — Bufferline

Open buffers show as tabs along the top.

| Map | Action |
| --- | --- |
| `<S-h>` / `<S-l>` (or `[b` / `]b`) | Previous / next tab |
| `<leader>bd` | Close buffer |
| `<leader>bo` | Close all other buffers |
| `<leader>bp` | Pick a tab by letter |

> Note: `<S-h>`/`<S-l>` shadow vim's "cursor to top/bottom of screen" motions.

Inside Oil:
| Map     | Action                              |
| ------- | ----------------------------------- |
| `<CR>`  | Open file / enter directory         |
| `-`     | Go to parent directory              |
| `_`     | Open cwd                            |
| `%`     | Create file (netrw-style)           |
| `d`     | Create directory                    |
| `<C-s>` | Open in vertical split              |
| `<C-h>` | Open in horizontal split            |
| `<C-t>` | Open in new tab                     |
| `<C-p>` | Preview file                        |
| `g.`    | Toggle hidden files                 |
| `g?`    | Show all Oil keymaps                |

### Fuzzy finder — Telescope

| Map           | Action                  |
| ------------- | ----------------------- |
| `<leader>ff`  | Find files              |
| `<leader>fg`  | Live grep across project|
| `<leader>fb`  | Switch buffers          |
| `<leader>fh`  | Help tags               |
| `<leader>fr`  | Resume last search      |
| `<leader>ft`  | Theme picker (persists) |
| `<leader>fo`  | Recent files            |
| `<leader>fd`  | Diagnostics             |
| `<leader>fk`  | Keymaps                 |
| `<leader>fw`  | Grep word under cursor  |
| `<leader>ft`  | TODO / FIXME comments   |
| `<leader>fl`  | Harpoon list in Telescope|

fzf-native powers the sorting, and `ui-select` renders LSP code actions as a telescope dropdown.

Inside Telescope: `<C-n>` / `<C-p>` move, `<CR>` open, `<C-x>` open in hsplit, `<C-v>` vsplit, `<C-t>` tab, `<Esc>` close.

### Quick file marks — Harpoon

Bookmark files you jump between constantly (e.g. controller + model + view).

| Map        | Action                          |
| ---------- | ------------------------------- |
| `<leader>a`| Pin current file                |
| `<C-e>`    | Open Harpoon quick menu         |
| `<C-n>`    | Next file in Harpoon list       |
| `<C-p>`    | Previous file in Harpoon list   |

### Git — Gitsigns + Diffview + Lazygit + Fugitive

Two layers: `<leader>h…` for **hunk-level** work in the current buffer (gitsigns), `<leader>g…` for **big-picture views** (diffview, lazygit, telescope, fugitive).

| Map           | Action                                        |
| ------------- | --------------------------------------------- |
| `<leader>gg`  | Lazygit (floating, full git TUI)              |
| `<leader>gd`  | Toggle diff view of all uncommitted changes   |
| `<leader>gm`  | Diff branch against `origin/HEAD` (PR view)   |
| `<leader>gh`  | File history — current file (or selection)    |
| `<leader>gH`  | File history — whole repo                     |
| `<leader>gl`  | Lazygit log view                              |
| `<leader>gs`  | Fugitive status (`s` stage, `cc` commit)      |
| `<leader>gB`  | Full-file blame                               |
| `<leader>gf`  | Telescope: changed files                      |
| `<leader>gc` / `<leader>gC` | Telescope: commits / buffer commits |
| `<leader>gb`  | Telescope: branches (`<CR>` checks out)       |

Live gutter shows added / changed / removed lines.

| Map           | Action                                  |
| ------------- | --------------------------------------- |
| `]c` / `[c`   | Next / previous hunk                    |
| `<leader>hs`  | Stage hunk (works in visual)            |
| `<leader>hr`  | Reset hunk (works in visual)            |
| `<leader>hS`  | Stage whole buffer                      |
| `<leader>hu`  | Undo last stage                         |
| `<leader>hR`  | Reset whole buffer                      |
| `<leader>hp`  | Preview hunk inline                     |
| `<leader>hb`  | Blame current line                      |
| `<leader>hd`  | Diff against index                      |
| `<leader>hD`  | Diff against last commit                |
| `<leader>tb`  | Toggle line-blame display               |
| `<leader>tD`  | Toggle deleted lines inline             |


### Integrated terminal — Toggleterm

| Map           | Action                              |
| ------------- | ----------------------------------- |
| `<C-\>`       | Toggle floating terminal            |
| `<leader>tt`  | Floating terminal                   |
| `<leader>tv`  | Vertical split terminal             |
| `<leader>th`  | Horizontal split terminal           |

Inside terminal mode: `<Esc>` returns to Normal mode. `<C-h/j/k/l>` switch windows without leaving terminal mode.

Switching between splits from a normal buffer: `<C-h>` / `<C-l>` (left / right — these also cross into tmux panes via vim-tmux-navigator), or the built-in `<C-w>` + `h/j/k/l` for any direction (`<C-w>w` cycles).

### Editing power-ups

- **Autopairs** — `(`, `[`, `"` auto-close as you type.
- **Surround** (nvim-surround) — `ysiw"` wrap word in quotes, `cs"'` change `"` to `'`, `ds(` delete surrounding parens, visual `S<char>` wraps selection.
- **Comment toggling** — built into nvim: `gcc` toggles a line, `gc` + motion or visual selection.
- **Text objects** (treesitter) — `dif`/`daf` delete in/around function, `viC`/`vaC` select in/around class, `cia` change argument; jump with `]f`/`[f` (functions) and `]C`/`[C` (classes).
- **Project search & replace** (grug-far) — `<leader>S` opens a live ripgrep find/replace panel across the repo (visual `<leader>S` pre-fills the selection). Edit the fields, inspect the preview, then `<localleader>r`… see `g?` in the panel.
- **TODO comments** — `TODO:`/`FIXME:`/`HACK:` highlight in code; `]t`/`[t` jump between them, `<leader>ft` lists all.
- **Indent guides** — subtle vertical scope lines (indent-blankline).

### Sessions — persistence.nvim

Window/buffer layout is saved per directory automatically on exit.

| Map | Action |
| --- | --- |
| `<leader>qs` | Restore the session for the current directory |
| `<leader>ql` | Restore whatever session was last saved |
| `<leader>qd` | Stop saving this session |

### Keymap discovery — Which-key

Start any leader sequence (e.g. press `<Space>` and wait) — a popup lists all next-key options grouped by category. Buffer-specific list: `<leader>?`.

### Undo history — Undotree

`<leader>u` toggles a tree view of every edit you've ever made to a file. Persistent across sessions (undofile is enabled).

### Diagnostics signs

| Sign | Severity     |
| ---- | ------------ |
| `✘`  | Error        |
| `▲`  | Warning      |
| `⚑`  | Hint         |
| `»`  | Info         |

---

## Language support matrix

| Language        | LSP                            | Formatter             | Debugger           | Notes                          |
| --------------- | ------------------------------ | --------------------- | ------------------ | ------------------------------ |
| **C# / .NET**   | `roslyn` (via roslyn.nvim)     | `csharpier`           | `netcoredbg`       | Refactor, rename, code lens    |
| **Razor**       | `rzls`                         | —                     | (via netcoredbg)   | `.razor`, `.cshtml`            |
| **TypeScript**  | `ts_ls`                        | prettierd / prettier  | `js-debug-adapter` | Includes React TSX             |
| **JavaScript**  | `ts_ls`, `eslint`              | prettierd / prettier  | `js-debug-adapter` | Includes JSX                   |
| **Angular**     | `angularls`                    | prettier              | js-debug           | Auto-detects `angular.json`    |
| **Python**      | `pyright`                      | `black`               | `debugpy`          |                                |
| **C / C++**     | `clangd`                       | clangd                | `codelldb`         |                                |
| **Dart / Flutter** | flutter-tools (Dart Analysis)| dart format           | flutter DAP        | Hot reload via `<leader>FR`    |
| **Lua**         | `lua_ls`                       | `stylua`              | —                  | `vim` global pre-configured    |
| **PHP**         | `intelephense`                 | prettier              | —                  | `<leader>cc` runs php-cs-fixer |
| **HTML**        | `html`                         | prettier              | —                  |                                |
| **CSS**         | `cssls`                        | prettier              | —                  | Hex/rgb colors highlighted     |
| **JSON**        | `jsonls`                       | prettier              | —                  |                                |
| **YAML**        | `yamlls`                       | prettier              | —                  |                                |
| **XML**         | `lemminx`                      | —                     | —                  |                                |
| **Markdown**    | —                              | prettier              | —                  | Preview: `<leader>mp` (browser) / `<leader>mg` (in-nvim) |

---

## Keymap reference

> Leader = `<Space>`.

### Editing & motion (built into this config)

| Map                       | Action                                            |
| ------------------------- | ------------------------------------------------- |
| `J` / `K` (visual)        | Move selected lines down / up                     |
| `J` (normal)              | Join lines, cursor stays                          |
| `<C-d>` / `<C-u>`         | Half-page down / up, cursor centered              |
| `n` / `N`                 | Search next / prev, centered                      |
| `<C-c>` (insert)          | Same as `<Esc>`                                   |
| `<leader>p` (visual)      | Paste without overwriting the clipboard           |
| `<leader>D`               | Delete to black hole (don't clobber clipboard)    |
| `<leader>e`               | File tree sidebar (nvim-tree)                     |
| `-`                       | Open parent directory (Oil)                       |
| `<C-h>` / `<C-l>`         | Go to left / right window — crosses into tmux panes too |
| `<leader>s`               | Replace word under cursor on current line         |
| `<leader>y`               | OSC52 yank (works over SSH)                       |
| `<leader>cx`              | `chmod +x` current file                           |
| `<leader>rl`              | Reload `init.lua`                                 |
| `<leader><leader>`        | `:source` current file                            |

### Quickfix / location lists

| Map           | Action                  |
| ------------- | ----------------------- |
| `<C-k>` / `<C-j>` | Next / prev quickfix |
| `<leader>k` / `<leader>j` | Next / prev location list |

### LSP

| Map        | Action            |
| ---------- | ----------------- |
| `K`        | Hover docs        |
| `gd`       | Definition        |
| `gD`       | Declaration       |
| `gi`       | Implementation    |
| `go`       | Type definition   |
| `gr`       | References        |
| `gs`       | Signature help    |
| `gl`       | Diagnostic float  |
| `<F2>`     | Rename            |
| `<F3>`     | Format (LSP)      |
| `<F4>`     | Code action       |
| `<leader>l`| Format (Conform)  |
| `<leader>tf`| Toggle format on save |

### Debugging (DAP)

| Map            | Action                          |
| -------------- | ------------------------------- |
| `<F5>`         | Continue / start                |
| `<F10>`        | Step over                       |
| `<F11>`        | Step into                       |
| `<S-F11>`      | Step out                        |
| `<leader>db`   | Toggle breakpoint               |
| `<leader>dB`   | Conditional breakpoint          |
| `<leader>dc`   | Clear all breakpoints           |
| `<leader>dr`   | Open DAP REPL                   |
| `<leader>dl`   | Re-run last session             |
| `<leader>du`   | Toggle DAP UI panels            |
| `<leader>de`   | Eval expression under cursor    |

### Claude (`<leader>C`)

| Map           | Action                          |
| ------------- | ------------------------------- |
| `<leader>Cc`  | Toggle Claude pane              |
| `<leader>Cf`  | Focus Claude pane               |
| `<leader>Cm`  | Choose model                    |
| `<leader>Cb`  | Add current buffer to context   |
| `<leader>Cs`  | Send visual selection (in Oil: add file) |
| `<leader>Ca`  | Accept proposed diff            |
| `<leader>Cd`  | Reject proposed diff            |
| `<leader>Cx`  | Connection status               |

### Markdown (`<leader>m`, only in `.md` files)

| Map           | Action                                     |
| ------------- | ------------------------------------------ |
| `<leader>mp`  | Start browser preview (live-updating)      |
| `<leader>mt`  | Toggle browser preview                     |
| `<leader>ms`  | Stop browser preview                       |
| `<leader>mg`  | Glow preview (inside nvim, requires `glow` CLI) |

### Flutter (`<leader>F`)

| Map           | Action               |
| ------------- | -------------------- |
| `<leader>Fr`  | Run Flutter app      |
| `<leader>FR`  | Hot restart          |
| `<leader>Fq`  | Quit Flutter session |
| `<leader>Fd`  | Pick device          |
| `<leader>Fe`  | Pick emulator        |
| `<leader>Fo`  | Toggle widget outline|
| `<leader>Fl`  | Clear logs           |

> Hot **reload** happens automatically on save once a Flutter session is running.

---

## Debugging guide

The DAP setup mirrors VS Code's debugging UX:

1. **Open the file** you want to debug.
2. **Set a breakpoint** with `<leader>db` (a red `●` appears in the gutter).
3. **Start debugging** with `<F5>`.
   - On first run for a new adapter, Mason installs it; this can take a minute.
   - For C#, you'll be prompted for the path to your `.dll` (defaults to `bin/Debug/`).
   - For Python, the current file launches.
4. **DAP UI opens automatically** — left pane shows scopes / watches / breakpoints / stacks; bottom shows REPL.
5. **Step** with `<F10>` (over), `<F11>` (into), `<S-F11>` (out). Continue with `<F5>`.
6. **Hover a variable** — its current value renders inline (virtual text).
7. **Evaluate any expression**: select it in visual mode and press `<leader>de`.

When the program exits, DAP UI auto-closes. Re-run with `<leader>dl`.

### Per-language notes

- **Python:** uses debugpy from Mason. No `launchSettings` needed.
- **C# / .NET:** publishes to `bin/Debug/`. Build first (`dotnet build`), then `<F5>`, then pick the `.dll`.
- **C / C++:** uses `codelldb`. Compile with `-g` for symbols. You'll be prompted for the executable path.
- **JavaScript / TypeScript / React:** uses `js-debug-adapter`. Best for Node services and React running in Chrome (attach mode).
- **Flutter:** debugging is fully integrated — `<F5>` works once `<leader>Fr` has started a session.

---

## AI assistance (Claude Code)

This config integrates [Claude Code](https://claude.com/claude-code) via [`coder/claudecode.nvim`](https://github.com/coder/claudecode.nvim).

1. Install the CLI once: `npm i -g @anthropic-ai/claude-code` then run `claude` and authenticate.
2. In Neovim, `<leader>Cc` opens a Claude pane.
3. **Share context** with Claude:
   - Add current buffer: `<leader>Cb`
   - Send visual selection: select text, then `<leader>Cs`
   - Add a file from Oil: navigate to it in Oil, then `<leader>Cs`
4. **When Claude proposes a diff**, accept with `<leader>Ca` or reject with `<leader>Cd`.

To resume a previous conversation, exit the Claude pane, run `claude --resume` from a terminal (`<leader>tt`), then reconnect with `<leader>Cc`. Or use `<leader>Cm` to switch models on the fly.

---

## Customization

### Change theme

11 themes are installed (all with transparent backgrounds): tokyonight, catppuccin, dracula, rose-pine, gruvbox, kanagawa, nightfox (incl. carbonfox/duskfox/nordfox/terafox), onedark, everforest, nord, and oxocarbon.

- `<leader>ft` — Telescope theme picker with live preview; `<CR>` applies **and persists** the choice across restarts, `<Esc>` keeps your current theme
- `:Theme <name>` — switch directly (tab-completes); `:Theme` with no args opens the picker

The chosen theme is saved to `~/.local/share/nvim/theme` and re-applied on startup (see `lua/config/theme.lua`). To add another theme, drop its plugin spec into `lua/plugins/colors.lua` with `lazy = false`.

### Change leader key

Edit `lua/config/keybinds.lua` line 2 — `vim.g.mapleader`.

### Add a plugin

Create a new file in `lua/plugins/`:

```lua
-- lua/plugins/myplugin.lua
return {
    "author/plugin-name",
    config = function()
        require("plugin-name").setup({})
    end,
}
```

Save, reopen nvim, run `:Lazy sync`.

### Add a language

1. Add the parser to `treesitter.lua`'s `ensure_installed`.
2. Add the LSP to `lsp.lua`'s `ensure_installed`.
3. Add the formatter to `formatter.lua` under the right filetype.
4. (Optional) Add the DAP adapter to `dap.lua`'s `mason-nvim-dap` `ensure_installed`.

### Disable autoformat on save

Press `<leader>tf` to toggle it for the session. To change the default, edit `format_on_save` in `lua/plugins/formatter.lua`.

---

## Troubleshooting

| Symptom                                         | Fix                                                          |
| ----------------------------------------------- | ------------------------------------------------------------ |
| Plugins didn't install                          | `:Lazy sync` then restart                                    |
| LSP not attaching                               | `:LspInfo` — check the server is installed (`:Mason`)        |
| `:Mason` says a tool failed                     | Check the log: `:MasonLog`. Usually missing system dep.      |
| `clangd` / `lemminx` won't install              | They ship as zip archives — install `unzip`, then `:MasonInstall clangd lemminx` |
| "Locale does not support UTF-8" in checkhealth  | Arch/WSL: uncomment `en_US.UTF-8` in `/etc/locale.gen`, run `sudo locale-gen` |
| Treesitter errors on a parser                   | `:TSUpdate` then `:TSInstall <lang>`                         |
| Telescope live grep returns nothing             | Install `ripgrep` (`rg --version` to verify)                 |
| Telescope find files returns nothing            | Install `fd-find` and symlink to `fd`                        |
| Icons look like boxes / question marks          | Install and use a [Nerd Font](https://www.nerdfonts.com)     |
| Clipboard doesn't share with system             | `unnamedplus` requires xclip / wl-clipboard / OSC52 over SSH |
| Claude pane doesn't open                        | `which claude` — make sure the CLI is on PATH                |
| C# LSP not attaching                            | `:Mason` install `roslyn`; first attach is slow              |
| DAP says "no configuration for filetype"        | Open the language file first, then `<F5>` — Mason will auto-install on first run |
| Flutter device picker is empty                  | Run `flutter doctor` outside nvim; resolve any errors        |
| Permission errors editing config files          | `sudo chown -R $USER:$USER ~/.config/nvim`                   |
| WSL: browser preview doesn't open               | Preview auto-opens the Windows default browser via `powershell.exe`; the URL (fixed port `8899`) is also echoed for ctrl+click. See `lua/plugins/markdown.lua` |

### Useful inspection commands

| Command         | Purpose                            |
| --------------- | ---------------------------------- |
| `:checkhealth`  | Holistic environment check         |
| `:Lazy`         | Plugin manager UI                  |
| `:Mason`        | LSP / formatter / DAP installer    |
| `:LspInfo`      | Active LSP clients for buffer      |
| `:LspLog`       | LSP server logs                    |
| `:DapShowLog`   | Debug adapter logs                 |
| `:ConformInfo`  | What formatter would run, and why  |
| `:TSInstallInfo`| Treesitter parser status           |

---

## Credits

Plugins used (and their authors):

- **Plugin manager:** [folke/lazy.nvim](https://github.com/folke/lazy.nvim)
- **Theme:** [folke/tokyonight.nvim](https://github.com/folke/tokyonight.nvim)
- **LSP:** [neovim/nvim-lspconfig](https://github.com/neovim/nvim-lspconfig), [williamboman/mason.nvim](https://github.com/williamboman/mason.nvim), [seblyng/roslyn.nvim](https://github.com/seblyng/roslyn.nvim), [tris203/rzls.nvim](https://github.com/tris203/rzls.nvim)
- **Completion:** [saghen/blink.cmp](https://github.com/saghen/blink.cmp), [rafamadriz/friendly-snippets](https://github.com/rafamadriz/friendly-snippets)
- **Editing:** [windwp/nvim-autopairs](https://github.com/windwp/nvim-autopairs), [kylechui/nvim-surround](https://github.com/kylechui/nvim-surround), [MagicDuck/grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim), [folke/todo-comments.nvim](https://github.com/folke/todo-comments.nvim), [lukas-reineke/indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim)
- **Sessions:** [folke/persistence.nvim](https://github.com/folke/persistence.nvim)
- **Diagnostics:** [folke/trouble.nvim](https://github.com/folke/trouble.nvim)
- **Treesitter:** [nvim-treesitter/nvim-treesitter](https://github.com/nvim-treesitter/nvim-treesitter)
- **Telescope:** [nvim-telescope/telescope.nvim](https://github.com/nvim-telescope/telescope.nvim)
- **File explorer:** [stevearc/oil.nvim](https://github.com/stevearc/oil.nvim), [nvim-tree/nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua)
- **Buffer tabs:** [akinsho/bufferline.nvim](https://github.com/akinsho/bufferline.nvim)
- **Marks:** [ThePrimeagen/harpoon](https://github.com/ThePrimeagen/harpoon)
- **Git:** [lewis6991/gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim), [sindrets/diffview.nvim](https://github.com/sindrets/diffview.nvim), [tpope/vim-fugitive](https://github.com/tpope/vim-fugitive), [lazygit](https://github.com/jesseduffield/lazygit) via [folke/snacks.nvim](https://github.com/folke/snacks.nvim)
- **Debugger:** [mfussenegger/nvim-dap](https://github.com/mfussenegger/nvim-dap), [rcarriga/nvim-dap-ui](https://github.com/rcarriga/nvim-dap-ui), [theHamsta/nvim-dap-virtual-text](https://github.com/theHamsta/nvim-dap-virtual-text), [jay-babu/mason-nvim-dap.nvim](https://github.com/jay-babu/mason-nvim-dap.nvim)
- **Formatter:** [stevearc/conform.nvim](https://github.com/stevearc/conform.nvim)
- **Terminal:** [akinsho/toggleterm.nvim](https://github.com/akinsho/toggleterm.nvim)
- **Discoverability:** [folke/which-key.nvim](https://github.com/folke/which-key.nvim)
- **AI:** [coder/claudecode.nvim](https://github.com/coder/claudecode.nvim)
- **Flutter:** [nvim-flutter/flutter-tools.nvim](https://github.com/nvim-flutter/flutter-tools.nvim)
- **Statusline:** [nvim-lualine/lualine.nvim](https://github.com/nvim-lualine/lualine.nvim)
- **Dashboard:** [folke/snacks.nvim](https://github.com/folke/snacks.nvim) (also powers the lazygit float)
- **Undo:** [mbbill/undotree](https://github.com/mbbill/undotree)
- **Markdown:** [iamcco/markdown-preview.nvim](https://github.com/iamcco/markdown-preview.nvim), [ellisonleao/glow.nvim](https://github.com/ellisonleao/glow.nvim)

---

## License

MIT — do whatever you want with it.
