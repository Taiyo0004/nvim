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

---

## Installation (From Scratch)

### Windows (PowerShell)

1. **Install prerequisites:**
   ```powershell
   winget install Neovim.Neovim
   winget install Git.Git
   winget install BurntSushi.ripgrep.MSVC
   winget install sharkdp.fd
   winget install OpenJS.NodeJS.LTS
   winget install Python.Python.3.13
   ```
   *(Restart your terminal after installing so everything is added to `PATH`.)*

2. **Install `tree-sitter-cli`** (for compiling Treesitter parsers):
   ```powershell
   npm install -g tree-sitter-cli
   ```

3. **Back up any existing Neovim config** (skip if fresh machine):
   ```powershell
   if (Test-Path "$env:LOCALAPPDATA\nvim") { Move-Item "$env:LOCALAPPDATA\nvim" "$env:LOCALAPPDATA\nvim.bak" }
   if (Test-Path "$env:LOCALAPPDATA\nvim-data") { Move-Item "$env:LOCALAPPDATA\nvim-data" "$env:LOCALAPPDATA\nvim-data.bak" }
   ```

4. **Clone this repository:**
   ```powershell
   git clone https://github.com/Taiyo0004/nvim.git "$env:LOCALAPPDATA\nvim"
   ```

5. **Launch Neovim:**
   ```powershell
   nvim
   ```
   On first launch, `vim.pack` will automatically download all plugins, Mason will install `basedpyright`, `ruff`, `debugpy`, `lua_ls`, and `stylua`, and Treesitter will install language parsers. Restart Neovim once installations finish, then run `:checkhealth taiyo` to verify.

---

### macOS / Linux

1. **Install prerequisites:**
   - **macOS (Homebrew):**
     ```bash
     brew install neovim git ripgrep fd node python tree-sitter-cli
     ```
   - **Ubuntu / Debian:**
     ```bash
     sudo apt update && sudo apt install -y git ripgrep fd-find make unzip gcc python3 python3-venv python3-pip nodejs npm
     sudo npm install -g tree-sitter-cli
     ```
     *(Install Neovim >= 0.12 from [GitHub Releases](https://github.com/neovim/neovim/releases) if your distro package is older.)*

2. **Back up any existing Neovim config:**
   ```bash
   [ -d ~/.config/nvim ] && mv ~/.config/nvim ~/.config/nvim.bak
   [ -d ~/.local/share/nvim ] && mv ~/.local/share/nvim ~/.local/share/nvim.bak
   ```

3. **Clone this repository:**
   ```bash
   git clone https://github.com/Taiyo0004/nvim.git ~/.config/nvim
   ```

4. **Note for Linux/macOS debugging:** In `lua/custom/plugins/debug.lua`, change `/venv/Scripts/python.exe` to `/venv/bin/python` for Mason's `debugpy`.

5. **Launch Neovim:**
   ```bash
   nvim
   ```

---

## Updating

- **Update plugins:** `:lua vim.pack.update()`
- **Check plugin status (offline):** `:lua vim.pack.update(nil, { offline = true })`
- **Update LSPs / tools:** `:Mason` (press `U` to update all)
- **Check config health:** `:checkhealth taiyo`

---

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
| `<Space>f` | Format buffer *(also runs on save for Python)* |
| `<Space>b` / `<Space>B` | Toggle breakpoint / Conditional breakpoint |
| `<F5>` / `<F1>` / `<F2>` / `<F3>` | Debug: Continue / Step Into / Over / Out |
| `<F7>` | Toggle Debug UI |
| `<Space>nr` / `<Space>nf` / `<Space>nd` | Run nearest test / Run file / Debug nearest test |
| `<Space>ns` / `<Space>no` | Toggle test summary / Open test output |
