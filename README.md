<p align="center">
  <picture>
    <source media="(prefers-color-scheme: dark)" srcset="assets/logo-dark.png">
    <img src="assets/logo-light.png" width="480" alt="NEOVIM">
  </picture>
</p>

<p align="center">
  <a href="https://neovim.io"><img src="https://img.shields.io/badge/Neovim-0.12%2B-57A143?logo=neovim&logoColor=white" alt="Neovim 0.12+"></a>
  <a href="https://www.lua.org"><img src="https://img.shields.io/badge/Lua-2C2D72?logo=lua&logoColor=white" alt="Lua"></a>
  <a href="https://github.com/folke/lazy.nvim"><img src="https://img.shields.io/badge/plugins-lazy.nvim-blue" alt="lazy.nvim"></a>
  <a href="https://github.com/leorsousa05/nvim-config/commits/main"><img src="https://img.shields.io/github/last-commit/leorsousa05/nvim-config" alt="Last commit"></a>
</p>

My personal Neovim configuration: LSP, Treesitter, completion, fuzzy finding, a file explorer, formatting, and a start screen, all managed by [lazy.nvim](https://github.com/folke/lazy.nvim).

> [!NOTE]
> This is my personal setup, shared as a reference. Feel free to copy pieces you like, but expect to adjust keymaps and languages to your own workflow.

## Features

### Start screen

Opening `nvim` without a file shows recent files, quick actions, and the startup time.

![Start screen with quick actions and recent files](assets/screenshot-dashboard.png)

### Editing

Code editing with LSP, Treesitter, completion, a file explorer, and fuzzy finding.

![Editing a Lua file with the explorer, statusline, and Treesitter highlighting](assets/screenshot-editor.png)

- **LSP** through `nvim-lspconfig` and `mason.nvim`, with servers for Lua, Python, TypeScript, Bash, JSON, and C
- **Completion** with `blink.cmp`
- **Treesitter** highlighting for the main languages
- **Fuzzy finding** with Telescope and the native fzf matcher
- **File explorer** with `neo-tree.nvim`, and jump-by-label with `flash.nvim`
- **Formatting** with `conform.nvim` (Stylua, Ruff, Prettier), format on save
- **Git** signs, diffs, and file history
- **UI**: Catppuccin Mocha, Lualine, bufferline, Noice, and indent guides

### Plugin management

lazy.nvim with a lockfile, so the setup is reproducible.

## Requirements

- Neovim 0.12 or newer
- `git`, `make`, and a C compiler (for `telescope-fzf-native`)
- [ripgrep](https://github.com/BurntSushi/ripgrep#installation) (for live grep)
- Node.js and npm (for language servers and the Treesitter CLI)
- [tree-sitter CLI](https://github.com/tree-sitter/tree-sitter/tree/master/crates/cli) (compiles parsers)

## Installation

Back up your current configuration first, then clone this repository into the Neovim config path:

```sh
git clone https://github.com/leorsousa05/nvim-config ~/.config/nvim
nvim
```

On first launch, lazy.nvim installs the plugins and Mason installs the language servers and formatters. Restart Neovim once it finishes.

> [!TIP]
> Run `:checkhealth` after the first launch to confirm the LSP, Treesitter, and providers are working.

## Structure

```
init.lua                  Entry point
lua/
├── config/
│   ├── options.lua       Editor options and leader key
│   └── lazy.lua          lazy.nvim bootstrap and plugin import
└── plugins/
    ├── dashboard.lua     Start screen (snacks.dashboard)
    ├── editor.lua        Telescope, neo-tree, git, formatting, search, diffs
    ├── lsp.lua           Completion, LSP, Mason, formatters
    ├── markdown.lua      Markdown rendering
    ├── navigation.lua    flash.nvim and harpoon
    ├── session.lua       Session restore
    ├── terminal.lua      Floating terminal
    ├── treesitter.lua    Parsers and highlighting
    └── ui.lua            Theme, statusline, bufferline, notifications, indent guides
```

Each plugin lives in the file for its area, with its keymaps next to its config.

## Keymaps

The leader key is `<Space>`. Press it and wait to see the options through which-key.

| Keys | Action |
| --- | --- |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fr` | Recent files |
| `<leader>fR` | Search and replace (grug-far) |
| `<leader>e` | Toggle file explorer |
| `<leader>j` | Jump to a location (flash) |
| `<leader>a` / `<leader>h` | Mark file / open Harpoon menu |
| `<leader>1`–`<leader>4` | Jump to Harpoon file 1–4 |
| `gd` | Go to definition |
| `<leader>rn` | Rename symbol |
| `<leader>ca` | Code action |
| `<leader>d` | Line diagnostics |
| `<leader>cf` | Format buffer |
| `<leader>xx` | Diagnostics list (trouble) |
| `<leader>gd` / `<leader>gh` | Git diff / file history |
| `<C-\>` | Toggle terminal |
| `<Tab>` / `<S-Tab>` | Next / previous buffer |
| `<leader>qs` | Restore session |

## Customization

- Add a plugin by creating a file in `lua/plugins/` that returns a lazy.nvim spec. It is imported automatically.
- Change the languages for Treesitter in `lua/plugins/treesitter.lua`, for LSP servers in `lua/plugins/lsp.lua`, and for formatters in `formatters_by_ft` in `lua/plugins/editor.lua`.

> [!WARNING]
> `lazy-lock.json` pins exact plugin versions. Run `:Lazy update` only when you want to upgrade everything, and commit the new lockfile.
