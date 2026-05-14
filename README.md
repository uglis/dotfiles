# dotfiles

Personal Neovim and tmux configuration — clean, fast, and keyboard-driven.

## Requirements

| Tool | Version | Notes |
|------|---------|-------|
| Neovim | >= 0.9 | Required |
| Git | any | For plugin installation |
| Nerd Font | any | Required for tmux status bar icons |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | any | For Telescope live_grep |
| fd | any | For Telescope find_files |
| xclip / wl-clipboard | any | System clipboard (Linux); macOS uses pbcopy out of the box |

### LSP & Formatters

The config auto-installs LSP servers via Mason. Install these formatters/linters manually if you want format-on-save:

- **C/C++**: clang-format
- **Python**: ruff
- **Go**: gofumpt, goimports, staticcheck
- **Rust**: rustfmt
- **Java**: google-java-format
- **Lua**: stylua
- **Bash**: shfmt

## Installation

```bash
# Neovim
cp -r nvim ~/.config/nvim

# Tmux
cp tmux/.tmux.conf ~/.tmux.conf
```

Then launch Neovim — lazy.nvim will bootstrap itself and install all plugins on first run.

## Structure

```
├── nvim/
│   ├── init.lua              # Entry point, lazy.nvim bootstrap
│   ├── lazy-lock.json         # Plugin version lock
│   └── lua/
│       ├── core/
│       │   ├── options.lua    # Editor settings
│       │   └── keymaps.lua    # General keybindings
│       └── plugins/
│           ├── completion.lua # nvim-cmp + LuaSnip
│           ├── editor.lua     # Telescope, NvimTree, Gitsigns, etc.
│           ├── lsp.lua        # Mason, lspconfig, Conform, nvim-lint
│           ├── theme.lua      # TokyoNight colorscheme
│           └── treesitter.lua # Treesitter + textobjects
└── tmux/
    └── .tmux.conf
```

## Keymaps overview

### Neovim

| Key | Action |
|-----|--------|
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Find buffers |
| `<leader>e` | Toggle file explorer |
| `<leader>w` / `<leader>q` | Save / Quit |
| `<leader>ca` | Code action |
| `<leader>rn` | Rename |
| `<leader>hs` / `<leader>hr` | Stage / Reset hunk |

### Tmux

| Key | Action |
|-----|--------|
| `C-a` | Prefix |
| `C-a \|` / `C-a -` | Horizontal / Vertical split |
| `C-h/j/k/l` | Navigate panes (seamless with vim) |
| `C-a H/J/K/L` | Resize panes |
| `C-a Tab` | Last window |

## Notes

- tmux uses `C-a` as prefix (not the default `C-b`)
- Clipboard integration (`unnamedplus`) requires `xclip` on X11 or `wl-clipboard` on Wayland; macOS users need nothing extra
- If you use macOS, replace `xclip` with `pbcopy` in `tmux/.tmux.conf` (line 75)
