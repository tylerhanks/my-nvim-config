# Tyler's Neovim Config

My personal Neovim config. Heavily borrowed from [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim).

## What's in it

| File | What it does |
| --- | --- |
| `init.lua` | Loads everything below, in order |
| `lua/config/options.lua` | Editor options; leader key is `<Space>` |
| `lua/config/keymaps.lua` | Basic keymaps, diagnostics, yank highlight |
| `lua/config/plugins/telescope.lua` | Fuzzy finder (+ native fzf sorter) and `<leader>s…` maps |
| `lua/config/plugins/lsp.lua` | LSP via nvim-lspconfig + Mason (auto-installs servers) |
| `lua/config/plugins/treesitter.lua` | Syntax highlighting / indent via nvim-treesitter (`main` branch) |
| `lua/config/plugins/cyberdream.lua` | Colorscheme (transparent background) |
| `lua/config/plugins/mini.lua` | mini.icons, mini.ai, mini.surround, mini.statusline |
| `lua/config/plugins/guess-indent.lua` | Detects indentation per file |

## Setting it up on a new computer

### 1. Install the prerequisites

| Tool | Why it's needed |
| --- | --- |
| **Neovim 0.12+** | `vim.pack` and `vim.pack` lockfiles only exist in 0.12 and later |
| `git` | `vim.pack` clones plugins with git |
| `make` and a C compiler | Builds `telescope-fzf-native.nvim`, and compiles treesitter parsers |
| `tree-sitter` CLI (0.25+) | The `main` branch of nvim-treesitter needs it to install parsers |
| `ripgrep` (`rg`) | Telescope's live grep (`<leader>sg`) and grep word (`<leader>sw`) |
| `curl`, `unzip`, `tar`, `gzip` | Mason uses these to download language servers |
| Node.js + `npm` | Mason installs `pyright`, `cssls` and `html` through npm |
| Go | Mason installs `gopls` with `go install` |
| A [Nerd Font](https://www.nerdfonts.com/) | Icons (`vim.g.have_nerd_font = true`); set it as your terminal font |

`fd` is optional; Telescope's file finder uses it when it's there.

**macOS (Homebrew):**

```sh
xcode-select --install   # git, make and the C compiler
brew install neovim ripgrep fd tree-sitter-cli node go
brew install --cask font-jetbrains-mono-nerd-font   # or any Nerd Font
```

**Debian/Ubuntu:** the `neovim` package from apt is usually too old. Install Neovim 0.12+ from the [GitHub releases](https://github.com/neovim/neovim/releases) instead, then:

```sh
sudo apt install git build-essential curl unzip tar gzip ripgrep fd-find nodejs npm golang
npm install -g tree-sitter-cli   # or download it from the tree-sitter releases page
```

Check the version with `nvim --version`; the first line must say 0.12 or later.

### 2. Clone the config

Move any existing config out of the way first:

```sh
mv ~/.config/nvim ~/.config/nvim.bak 2>/dev/null
mv ~/.local/share/nvim ~/.local/share/nvim.bak 2>/dev/null
```

Then clone this repo:

```sh
git clone https://github.com/tylerhanks/my-nvim-config.git ~/.config/nvim
```

### 3. First launch

```sh
nvim
```

On the first start:

1. `vim.pack` asks to confirm installing the plugins. Accept, and it clones them at the commits in `nvim-pack-lock.json`.
2. `telescope-fzf-native` is built with `make` right after it installs.
3. nvim-treesitter compiles the base parsers (bash, c, lua, markdown, vim, …) in the background.
4. Mason downloads the language servers and tools: `clangd`, `cssls`, `html`, `gopls`, `pyright`, `lua_ls`, `stylua`. Watch progress with `:Mason`.

Wait for the background installs to finish, then quit and reopen Neovim. Errors that show up during this first launch usually go away after the restart.

### 4. Check that it works

Run `:checkhealth` and look in particular at the `vim.pack`, `mason`, `nvim-treesitter`, `telescope` and `vim.lsp` sections. Most problems come from a missing tool in the table above.

A few quick checks:

- `<Space>sf` opens the Telescope file finder.
- `<Space>sg` live-greps the current directory (needs `rg`).
- Open a `.lua` file: it should have syntax highlighting, and `:checkhealth vim.lsp` should show `lua_ls` attached.

## Keeping plugins in sync

`nvim-pack-lock.json` is committed, so every machine gets the same plugin commits.

- **Update plugins:** run `:lua vim.pack.update()`, review the changes in the buffer it opens, and write it with `:w` to apply them. Commit the updated `nvim-pack-lock.json`.
- **Pick up updates made on another machine:** `git pull`, then restart Neovim. Run `:lua vim.pack.update(nil, { target = 'lockfile' })` if a plugin needs to move to the locked commit.
- **Remove a plugin:** delete its `vim.pack.add` line, restart, then run `:lua vim.pack.del({ 'plugin-name' })`.

## Where things live

| Path | Contents |
| --- | --- |
| `~/.config/nvim` | This repo |
| `~/.local/share/nvim/site/pack/core/opt` | Plugins installed by `vim.pack` |
| `~/.local/share/nvim/mason` | Language servers installed by Mason |
| `~/.local/share/nvim/site/parser` | Compiled treesitter parsers |

Everything under `~/.local/share/nvim` is generated. To start over, delete it and launch Neovim again.
