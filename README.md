# nvim

Personal Neovim config. f**k vscode.

## Requirements

- Neovim ≥ 0.12 (`vim.lsp.config`, `vim.lsp.enable`, `nvim-treesitter` `main` branch)
- `tree-sitter-cli` ≥ 0.26.1, **not** from npm (`cargo install tree-sitter-cli --locked` or a release binary)
- `git`, `curl`, `unzip` — plugin clone, tree-sitter parsers, Mason
- `make` + C compiler — builds `telescope-fzf-native`
- `ripgrep` — Telescope search
- `node` + `npm` — `tsc`, `vtsls`, `pyright`, `biome`, markdown preview build
- `python3` — Python tooling
- `xclip` — clipboard on X11. On Wayland or macOS, edit `vim.g.clipboard` in `init.lua` (`wl-copy`, `pbcopy`)
- A Nerd Font, for icons
- `tmux` (optional) — split navigation keys

```sh
# Debian/Ubuntu
sudo apt install neovim git curl unzip make gcc ripgrep nodejs npm python3 xclip
# Arch
sudo pacman -S neovim git curl unzip base-devel ripgrep nodejs npm python xclip
# Fedora
sudo dnf install neovim git curl unzip make gcc ripgrep nodejs npm python3 xclip
# macOS
brew install neovim git curl ripgrep node python xclip
```

`tree-sitter-cli` is not packaged at a usable version on Ubuntu 24.04
(`0.20.8`); install it with `cargo install tree-sitter-cli --version 0.26.13
--locked` (rustc ≥ 1.84) or grab a prebuilt binary from the tree-sitter
releases page. Anything ≥ 0.26.1 works with Neovim 0.12.

## Install

```sh
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
git clone https://github.com/Prawirdani/nveem-konfiq ~/.config/nvim
nvim
```

First launch installs everything and can take several minutes:

1. `lazy.nvim` clones plugins (versions pinned in `lazy-lock.json`).
2. `nvim-treesitter` (`main` branch) downloads and compiles the configured
   parsers with `tree-sitter-cli`.
3. `mason` installs LSP servers and formatters: `tsc`, `vtsls`, `tailwindcss`, `gopls`, `lua_ls`, `pyright`, `ruff`, `biome`, `clangd`, `dockerls`, `docker_language_server`, `docker_compose_language_service`, `emmet_language_server`, `bashls`, plus `stylua`, `gofumpt`, `golines`, `clang-format`, `prettier`, `sql-formatter`, `nginx-config-formatter`.

Restart Neovim when `:Lazy` and `:Mason` show no pending work.

## Usage notes

- `vtsls` and `tailwindcss` do not auto-start. Run `:LspStart vtsls` or `:LspStart tailwindcss`.
- Do not run `tsc` and `vtsls` on the same buffer.
- `:TsProjectDiagnostics` pulls errors for the whole TS project so neo-tree shows them without opening files.
- Health check: `:checkhealth`. Plugin and tool managers: `:Lazy`, `:Mason`.
