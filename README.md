# Neovim Configuration

Leader key: **Space** (`<leader>`)

## Structure

```text
.
├── init.lua                        # Entry point (loads lua/nazri/init.lua)
└── lua/nazri/
    ├── init.lua                    # Loads core config, bootstraps lazy.nvim, imports plugins
    ├── config/
    │   ├── options.lua             # Leader keys and vim.opt editor settings
    │   ├── keymaps.lua             # Core non-plugin keymaps
    │   └── autocmds.lua            # Core autocommands (transparency, Go save formatting)
    └── plugins/                    # Auto-discovered by lazy.nvim
        ├── colorscheme.lua         # rose-pine colorscheme
        ├── completion.lua          # nvim-cmp + LuaSnip
        ├── dap.lua                 # nvim-dap + nvim-dap-ui + nvim-dap-go
        ├── git.lua                 # vim-fugitive
        ├── harpoon.lua             # harpoon2
        ├── lsp.lua                 # mason, mason-lspconfig, nvim-lspconfig, diagnostics
        ├── telescope.lua           # telescope.nvim + picker keymaps
        └── treesitter.lua          # nvim-treesitter
```

## How to Extend

- **Add a plugin**: Create a new file in `lua/nazri/plugins/<name>.lua` returning a lazy.nvim plugin spec table. It is loaded automatically.
- **Add an LSP server**: Add an entry to the `servers` table in `lua/nazri/plugins/lsp.lua`. Both `mason-lspconfig` installation and `vim.lsp` configuration use that single table.
- **Add core options, keymaps, or autocommands**: Edit the matching file in `lua/nazri/config/`.

## General Mappings (`lua/nazri/config/keymaps.lua`)

| Key | Mode | Action |
|---|---|---|
| `<leader>pv` | n | Open file explorer (`:Ex`) |
| `J` | v | Move selected lines down |
| `K` | v | Move selected lines up |
| `n` | n | Next search result, center cursor |
| `N` | n | Previous search result, center cursor |
| `<leader>y` | n | Yank line to system clipboard |
| `<leader>y` | v | Yank selection to system clipboard |

## Telescope (`lua/nazri/plugins/telescope.lua`)

| Key | Mode | Action |
|---|---|---|
| `<leader>ff` | n | Find files |
| `<leader>fg` | n | Live grep |
| `<leader>fs` | n | Live grep |
| `<leader>fb` | n | List open buffers |
| `<leader>fh` | n | Search help tags |
| `<C-p>` | n | Find git-tracked files |
| `<leader>dd` | n | Workspace diagnostics |
| `<leader>df` | n | Current buffer diagnostics |

## Harpoon (`lua/nazri/plugins/harpoon.lua`)

| Key | Mode | Action |
|---|---|---|
| `<leader>a` | n | Add file to Harpoon list |
| `<C-e>` | n | Toggle Harpoon quick menu |
| `<C-h>` | n | Jump to Harpoon file 1 |
| `<C-t>` | n | Jump to Harpoon file 2 |
| `<C-n>` | n | Jump to Harpoon file 3 |
| `<C-s>` | n | Jump to Harpoon file 4 |

## Git (`lua/nazri/plugins/git.lua`)

| Key | Mode | Action |
|---|---|---|
| `<leader>gs` | n | Open Git status (fugitive) |

## LSP (`lua/nazri/plugins/lsp.lua`)

Configured servers: `pyright`, `lua_ls`, `gopls`, `rust_analyzer`, `ts_ls`.

Buffer-local mappings (active when an LSP server attaches):

| Key | Mode | Action |
|---|---|---|
| `K` | n | Show hover documentation |
| `gd` | n | Go to definition |
| `gr` | n | List references |
| `<leader>ca` | n | Code action |
| `<leader>rn` | n | Rename symbol |
| `<leader>D` | n | Go to type definition |
| `<C-k>` | i | Show function signature help |
| `<leader>e` | n | Show diagnostic in float |
| `[d` | n | Previous diagnostic |
| `]d` | n | Next diagnostic |

## Completion (`lua/nazri/plugins/completion.lua`)

| Key | Mode | Action |
|---|---|---|
| `<C-b>` | i | Scroll docs up |
| `<C-f>` | i | Scroll docs down |
| `<C-Space>` | i | Trigger completion |
| `<C-e>` | i | Cancel completion |
| `<CR>` | i | Confirm completion |

## Autocommands (`lua/nazri/config/autocmds.lua`)

| Event | Pattern | Action |
|---|---|---|
| `ColorScheme` | `*` | Keep `Normal`, `NormalFloat`, `FloatBorder`, `Pmenu` transparent |
| `BufWritePre` | `*.go` | Auto-organize imports and format on save (`gopls`) |
| `BufWritePre` | `*.rs` | Format on save (`rust_analyzer` / `rustfmt`) |

## Debug (`lua/nazri/plugins/dap.lua`)

| Key | Mode | Action |
|---|---|---|
| `<leader>db` | n | Toggle breakpoint |
| `<leader>dc` | n | Continue/start debugging |
| `<leader>dso` | n | Step over |
| `<leader>dsi` | n | Step into |
| `<leader>dsx` | n | Step out |
| `<leader>dr` | n | Open DAP REPL |
| `<leader>dl` | n | Re-run last debug session |
| `<leader>dB` | n | Watch byte slice as string |
