# Documentation for this neovim configuration

Single config for every machine (macOS laptop, linux desktop). Machine
differences are detected at startup rather than kept on separate branches:
anything that depends on an optional tool or a local checkout is skipped when
that tool is missing.

## Requirements

Required:

- neovim >= 0.11 (uses `vim.lsp.config` / `vim.lsp.enable`)
- `git` (bootstraps lazy.nvim and plugins)
- a C compiler and `make` (treesitter parsers, LuaSnip's jsregexp)
- [`tree-sitter` CLI](https://github.com/tree-sitter/tree-sitter) (nvim-treesitter `main` builds parsers with it)
- [`fzf`](https://github.com/junegunn/fzf) (fzf-lua pickers)
- [`fd`](https://github.com/sharkdp/fd) (`<leader>cd` / project pickers; `fdfind` on Debian/Ubuntu also works)
- [`ripgrep`](https://github.com/BurntSushi/ripgrep) (`fs` live grep)
- a [Nerd Font](https://www.nerdfonts.com) in the terminal (a v2-patched one is fine; see markdown.lua)

Recommended:

- `node`/`npm`: lets mason install `pyright` and `jsonls` (skipped otherwise)
- `unzip`, `curl`/`wget`: mason downloads

Optional, enabled automatically when present:

| tool | enables |
| --- | --- |
| `fish` | used as `:terminal` / `:!` shell (else `$SHELL`) |
| `R` | `r_language_server` (installed through mason), `Rscript` for `:RunFile` |
| `texlab`, `jdtls` | LaTeX / Java LSP (not installed by mason; put them on `PATH`) |
| `yazi` | yazi.nvim (`<leader>-`, `<leader>cw`, `<C-Up>`) |
| `ghci` (with Tidal) | tidal.nvim; prefers `~/.ghcup/bin/ghci-9.6.4` |
| `vscoqtop` | vscoq.nvim + Coqtail; prefers the Coq Platform app bundle on macOS |
| `~/.local/opt/clangd/bin/clangd` | pinned clangd instead of mason's (see lsp.lua) |
| `~/gowno/rsync.nvim` | local rsync.nvim fork (needs `cargo` to build) |
| `$SAND_DIR` (default `~/proj/sand`) | sand treesitter parser + `sand-lsp`; `queries/sand/*.scm` symlink into it |
| `~/.config/alacritty/alacritty.toml` with `# THEME = LIGHT` | light/dark theme variant in the terminal |
| neovide | GUI settings in `lua/core/extras/neovide.lua`; `guifont` is set only on macOS |

Run `:checkhealth` after first launch to see anything still missing.

## Offline machines and network homes

`lua/core/host.lua` detects two conditions at startup:

- **Offline** (e.g. the CERN Technical Network). Nothing is downloaded: lazy
  does not clone missing plugins, mason installs nothing, nvim-metals is
  disabled. If lazy.nvim itself is missing, nvim starts plain, with core
  options and keymaps only. Detected by one TCP connect to github.com, cached
  per host for a day. Force it with `NVIM_OFFLINE=1` (or `=0`).
- **Network home** (AFS, NFS, SMB, FUSE). Swap, undo, shada, logs and the Lua
  bytecode cache go to local disk instead: `$NVIM_LOCAL_DIR`, else
  `/opt/$USER/nvim` if `/opt/$USER` is writable, else `/var/tmp/$USER-nvim`.
  Writes there are local, and they keep working after an AFS token expires.
  Plugins and mason servers stay in `~/.local/share/nvim`.

Python without `node` (pyright needs it) falls back to `ruff`. Like clangd,
ruff only formats on save in projects that configure it (`ruff.toml`,
`.ruff.toml` or `[tool.ruff]` in `pyproject.toml`).

### Provisioning an offline AFS host (CERN TN VM)

The VM has the same AFS home as lxplus, and lxplus runs the same OS family
(EL9) with internet access. So install everything from lxplus and the VM
sees it straight away:

```sh
ssh lxplus
git clone <this repo> ~/.config/nvim        # later: git -C ~/.config/nvim pull
NVIM_OFFLINE=0 nvim --headless "+Lazy! restore" +qa          # plugins at lazy-lock.json
NVIM_OFFLINE=0 nvim --headless "+MasonInstall lua-language-server clangd ruff" +qa
# treesitter parsers: needs the tree-sitter CLI, built from source because the
# prebuilt one (mason, GitHub, npm) needs glibc >= 2.39 and EL9 has 2.34
CARGO_HOME=/tmp/$USER-cargo cargo install --locked --root ~/.local tree-sitter-cli
NVIM_OFFLINE=0 nvim --headless +TSInstallMissing +qa
```

The CLI lands in `~/.local/bin`, on AFS, so it is also usable on other EL9 hosts.
Parsers are compiled with `gcc` into `~/.local/share/nvim/site/parser`.

`nvim` and `fzf` are expected in `~/.local/bin` (on AFS, so on every host).
`fd`, `rg`, `git`, `gcc` and `make` come from the system.

## Layout

- `init.lua`: entrypoint
- `lua/core/`: options, lazy bootstrap, theme schedule, neovide/alacritty extras
- `lua/plugins/<category>/*.lua`: one lazy.nvim spec per file
- `lua/src/`: own code: highlights, commands, settings, keymaps (loaded after plugins)
- `lua/scripts/`: POSIX shell helpers for the fzf pickers



## Keymaps


# wishlist

- how to view all project diagnostics in one buffer
- a doc on how to use all lsp features (maybe remap the keymaps to be more intuitive)
    - go to definition
    - view all usages
    - when repeatedly stepping into sth (like go to definition), how to go forward/backward through the files
    - how to view file outline
- fix: `:` command completions 
    - quite barren now, some doc string per command would be nice,
    - also completions without me typing anything
    - improve performance (editor slows down when completion window open)
- a quick way to look through and open recent projects (`cd` into directory)
- a way to open a file for editing from anywhere on my device:
    - open at '~' by default
    - does not recursively scan directories (depth 1, maybe higher depth if current directory is small)
    - will open selected file in the current buffer, will not change cwd (identical functionality to :e)
    - would be nice: if instead of pressing 'enter' to open the file, i press some other key, it will open in a vsplit or hsplit
- a way to check what command is mapped to a specific key combination
- a way to check what key combination is mapped to a specific command
- a way to see all available commands/actions for my current context, and be able to search through them
- ...

- git history of file
