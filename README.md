# taiyo.nvim

Personal Neovim configuration (Neovim 0.12+ using built-in `vim.pack`), tailored for Python development.

## Features

- **Plugin Manager:** Built-in `vim.pack` (`:lua vim.pack.update()` to update)
- **LSP & Tooling:** `nvim-lspconfig` + `mason.nvim` (`basedpyright`, `ruff`, `lua_ls`, `stylua`)
- **Formatting:** `conform.nvim` with `ruff_organize_imports` and `ruff_format` on save
- **Completion & Snippets:** `blink.cmp` + `LuaSnip`
- **Virtual Environments:** `venv-selector.nvim`
- **Debugging:** `nvim-dap`, `nvim-dap-ui`, `nvim-dap-python` (`debugpy`)
- **Testing:** `neotest` + `neotest-python` (`pytest`)
- **Navigation & UI:** `telescope.nvim`, `which-key.nvim`, `gitsigns.nvim`, `mini.nvim`, `tokyonight.nvim`, `nvim-autopairs`, `indent-blankline.nvim`

## Requirements

- Neovim >= 0.12
- `git`, `rg` (ripgrep), `fd` (for `venv-selector.nvim`), `make` (optional)

## Structure

```text
.
├── init.lua                    # Core options, keymaps, LSP, formatting, treesitter
└── lua/
    ├── taiyo/
    │   ├── health.lua          # :checkhealth taiyo
    │   └── plugins/            # Built-in optional modules (autopairs, indent_line, etc.)
    └── custom/
        └── plugins/            # Auto-loaded custom plugins (venv, debug, test)
```

## Key Keymaps (`<Space>` as Leader)

| Keymap | Action |
| :--- | :--- |
| `<Space>pv` | Open `netrw` |
| `<Space>sf` / `<Space>sg` | Search files / Live grep |
| `<Space>v` | Select Python virtual environment |
| `<Space>f` | Format buffer |
| `<Space>b` / `<F5>` | Toggle breakpoint / Start debugging |
| `<Space>nr` / `<Space>ns` | Run nearest test / Toggle test summary |
