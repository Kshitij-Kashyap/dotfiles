# Neovim keybind cheat sheet

**Leader key:** `Space` (written as `<leader>` below)

View this in Neovim anytime with:
- `<leader>ch` → NvChad cheatsheet (also dashboard `ch`)
- `<leader>?` → open this `KEYBINDS.md` file
- `<leader>wK` → all mappings via which-key
- `<leader>wk` → query a which-key prefix

## Dashboard menu (keys are typed on the start screen)

| Keys | Action | Keys | Action |
|---|---|---|---|
| `ff` | Find File | `xx` | Diagnostics (Trouble) |
| `fn` | New File | `xt` | TODO comments |
| `fo` | Recent Files | `fm` | Format File |
| `fw` | Find Word | `oc` | OpenCode |
| `th` | Themes | `li` | LSP Info |
| `ch` | Mappings | `ms` | Mason |
| `hc` | Checkhealth | `tm` | Floating Terminal |
| `gs` | Git Status | `lz` | Lazy |
| `ot` | Outline (Aerial) | `dv` | Git Diff |
| `zm` | Zen Mode |  |  |

## Terminal

| Key | Action |
|---|---|
| `<leader>h` | New terminal in horizontal split |
| `<leader>v` | New terminal in vertical split |
| `<A-h>` | Toggle horizontal terminal |
| `<A-v>` | Toggle vertical terminal |
| `<A-i>` | Toggle floating terminal |
| `tm` (dashboard) | Toggle floating terminal |
| `<C-x>` | Leave terminal mode (in terminal) |
| `<C-\><C-n>` | Standard escape from terminal mode |

Terminals use **fish** (`vim.o.shell = /usr/bin/fish`).

## Editing

| Key | Action |
|---|---|
| `<A-Up>` / `<A-Down>` | Move the current whole line up / down (normal and insert mode) |

## Formatting, save, numbers

| Key | Action |
|---|---|
| `<leader>fm` | Format file (async, conform.nvim) |
| `<leader>F` | Format file (alias) |
| `<C-s>` | Save (normal, visual); format + save in insert mode |
| `<leader>n` | Toggle relative numbers |
| `<leader>N` | Toggle absolute numbers |
| `<leader>nn` | Toggle hybrid (absolute + relative) |
| `;` | Enter command mode |
| `jk` | Escape (insert mode) |
| `<leader>nv` | New empty buffer |

## Diagnostics and TODOs

| Key | Action |
|---|---|
| `<leader>xx` | Trouble diagnostics |
| `<leader>xw` | Buffer-only diagnostics |
| `<leader>xt` | Find TODO comments (Telescope) |
| `<leader>xT` | TODO comments in quickfix |
| `<leader>ds` | Diagnostics in location list |

## Telescope / files

| Key | Action |
|---|---|
| `<leader>ff` | Find files |
| `<leader>fa` | Find all files (hidden/unignored) |
| `<leader>fo` | Recent files |
| `<leader>fw` | Live grep |
| `<leader>fb` | Open buffers |
| `<leader>fh` | Help tags |
| `<leader>fz` | Fuzzy find in current buffer |
| `<leader>ma` | Marks |
| `<leader>cm` | Git commits |
| `<leader>gt` | Git status |
| `<leader>e` | Focus nvim-tree |

## Treesitter textobjects

| Key | Action |
|---|---|
| `af` / `if` | Select around / inside function |
| `ac` / `ic` | Select around / inside class |
| `]f` / `[f` | Next / previous function |
| `]c` / `[c` | Next / previous class |

## LSP

| Key | Action |
|---|---|
| `gd` | Go to definition |
| `gD` | Go to declaration |
| `<leader>D` | Go to type definition |
| `<leader>ra` | Rename |
| `<leader>wa` / `<leader>wr` | Add / remove workspace folder |
| `<leader>wl` | List workspace folders |

## Buffers and misc

| Key | Action |
|---|---|
| `<leader>b` | New buffer |
| `Tab` / `S-Tab` | Next / previous buffer |
| `<leader>x` | Close buffer |
| `<leader>/` | Toggle comment |
| `<leader>th` | Theme picker |
| `<Esc>` | Clear search highlights |

## Extra tools

| Key | Action |
|---|---|
| `<leader>o` | Toggle code outline (Aerial) |
| `<leader>dv` | Git diff view (Diffview) |
| `<leader>df` | Git file history |
| `<leader>z` | Zen mode (with Twilight dimming) |
| `<leader>ng` | Generate docstring (Neogen) |

## Harpoon (quick file marks)

| Key | Action |
|---|---|
| `<leader>a` | Add current file to Harpoon |
| `<leader>A` | Toggle Harpoon quick menu |
| `<leader>1` – `<leader>4` | Jump to Harpoon file 1–4 |

## mini.surround (default keys)

| Key | Action |
|---|---|
| `sa` | Add surrounding |
| `sd` | Delete surrounding |
| `sr` | Replace surrounding |
| `sf` / `sF` | Find surrounding (right / left) |
| `s?` | Show surrounding help |
