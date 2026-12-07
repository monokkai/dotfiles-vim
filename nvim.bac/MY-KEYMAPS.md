# monokkai keybindings — extracted before the craftzdog replace

Source: `~/.config/nvim.bak` (full backup of the pre-replace config).

## A. In keymaps.lua but IDENTICAL to craftzdog's (come free with his config)

Lines 1–56 of your `lua/config/keymaps.lua` are his file verbatim:
registers (`x`, `<Leader>p/P/c/C/d/D`), `+`/`-`, `dw`, `<C-a>`,
`<Leader>o/O`, `<C-m>`, `te`, `<tab>`/`<s-tab>`, `ss`/`sv`,
`sh`/`sj`/`sk`/`sl`.

Nothing to port — his config already has these.

## B. YOURS — must be re-added by hand

### LSP on the `;` prefix (`lua/config/keymaps.lua`)
| Key | Action |
| --- | --- |
| `;w` | Add all missing imports (`source.addMissingImports.ts` + unsuffixed) |
| `;W` | Code action menu (n + v) |
| `;a` | Rename symbol |
| `;g` | Go to definition |
| `;v` | Hover docs |

### Comments
| Key | Action |
| --- | --- |
| `;q` | Comment line (`gcc`, remap) |
| `;q` (v) | Comment selection (`gc`, remap) |

### Explorer / git / misc
| Key | Action |
| --- | --- |
| `<leader>t` | `Neotree toggle` |
| `sf` | oil.nvim `open_float(nil, { preview = {} })` — from `plugins/explorer.lua` |
| `lg` | snacks lazygit, 0.9×0.9 rounded, winblend 0 |
| `<C-j>` | `vim.diagnostic.goto_next()` |
| `<leader>r` | `diegomaajer.hsl.replaceHexWithHSL()` |
| `<leader>i` | `diegomaajer.lsp.toggleInlayHints()` |
| `:ToggleAutoformat` | user command → `diegomaajer.lsp.toggleAutoformat()` |

### Telescope (`lua/plugins/editor.lua`)
| Key | Action |
| --- | --- |
| `;f` | find_files (hidden, respects gitignore) |
| `;r` | live_grep (`--hidden`) |
| `;t` | help_tags |
| `;;` | resume last picker |
| `;e` | diagnostics |
| `;s` | treesitter symbols |
| `;c` | LSP incoming calls |
| `\\` | buffers |
| `<leader>fP` | find_files in lazy root |
| `<leader>th` | (toggle) |
| `<leader>tu` | (toggle) |

### Other plugin specs
| Key | Action | File |
| --- | --- | --- |
| `<Tab>` / `<S-Tab>` | BufferLineCycleNext / Prev | `plugins/ui.lua` |
| `<leader>z` | ZenMode | `plugins/ui.lua` |
| `<C-a>` / `<C-x>` | dial.nvim inc/dec (expr) | `plugins/coding.lua` |
| `gd` | telescope lsp_definitions (reuse_win=false) | `plugins/lsp.lua` |

## C. COLLISIONS — his config binds these to something else

`;f` `;r` `;c` `;;` `\\` `;e` `;g` — he binds all of these in
`lua/craftzdog/plugins/keymaps.lua`. Yours are telescope; his are his own
pickers. Keeping yours means overriding his on these keys.

He also binds `;h` `;n` `<c-j>` `<c-k>` `<leader>f` and a `<leader>g*` /
`<leader>d*` / `<leader>c*` family that your config does not use.

Note `<C-j>` is yours (diagnostic next) **and** his — a real conflict.
