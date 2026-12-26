# nvim
neovim configuration built with `lazy.nvim`.

## plugins
* actions-preview.nvim
* alpha-nvim
* blink-cmp-spell
* blink.cmp
* conform.nvim
* diffview.nvim
* friendly-snippets
* gitsigns.nvim
* lazy.nvim
* mini.icons
* neogit
* nvim-autopairs
* nvim-colorizer.lua
* nvim-treesitter
* nvim-web-devicons
* oil.nvim
* plenary.nvim
* render-latex.nvim
* telescope.nvim
* vim-lexical
* vimtex
* yazi.nvim

## themes
* koda.nvim
* mellow.nvim
* neomodern.nvim
* vague.nvim

Default theme is `gyokuro` (from `neomodern.nvim`), and the active theme/background is persisted via `:TelescopeThemePicker` (`<leader>tw`) and synced to the terminal background; `yazi.nvim` colors sync when opening Yazi.

## startup & file navigation
* Opening Neovim with a single directory argument (e.g. `nvim .`) opens Telescope `find_files` in that directory over Oil (`netrw` is disabled); closing the picker returns to Oil.
* `<leader>y` (normal) — open `yazi.nvim`
* `<leader>o` — open `oil.nvim`

## keymaps
Leader is `<Space>` and localleader is `\`.

### general
* `<leader>y` (visual) — yank to system clipboard (`"+y`)
* `<leader>Y` (normal) — yank line to system clipboard (`"+yy`)
* `J` / `K` (visual) — move selected lines down / up
* `<` / `>` (visual) — indent while keeping selection
* `<C-d>` / `<C-u>` — half-page scroll centered

### telescope
* `<leader>ff` — find files
* `<leader>fw` — live grep
* `<leader>fr` — recent files
* `<leader>fb` — buffers (`<C-d>` in insert mode deletes buffer)
* `<leader>fh` — help tags
* `<leader>tw` — theme selector

### lsp & formatting
Configured language servers: `clangd` (C/C++) and `lua_ls` (Lua). Format on save is handled by `conform.nvim` (`prettier`, `stylua`, `isort` + `black` when available for Python, `clang-format`).

* `gd` — go to definition
* `gD` — go to declaration
* `grr` — LSP references (Telescope)
* `<leader>ca` (normal, visual) — code actions (`actions-preview.nvim`)
* `<leader>d` — open diagnostic float

### tabs
* `H` / `L` — previous / next tab
* `<leader>1`..`<leader>4` — jump to tab 1..4
* `<leader>n` — new tab
* `<leader>D` — open current buffer in a new tab

### git
* `<leader>gg` — open `Neogit`
* `]g` / `[g` — next / previous git hunk (`gitsigns.nvim`)

## markdown & latex
* `vimtex` uses `sioyek` as the viewer and `xelatex` as the compiler engine.
* `render-latex.nvim` renders LaTeX equations in markdown buffers using the Kitty image protocol.
* `vim-lexical` and `blink-cmp-spell` provide `en_us` spellchecking and completion in markdown buffers.

## highlighting
* Tree-sitter highlighting uses installed parsers when available, falling back to syntax highlighting otherwise.
