# Config: omerxx base + my keybindings

Source: [omerxx/dotfiles](https://github.com/omerxx/dotfiles)
Backups: `~/.config/nvim.bac` (previous nvim), `~/.config/tmux.bac` (previous tmux)

## What came from him

| Area | What |
| --- | --- |
| nvim base | LazyVim |
| Theme | Catppuccin mocha, transparent background |
| LazyVim extras | mini-surround, dap, harpoon2, mini-files, docker, go, helm, json, markdown, terraform, typescript, yaml |
| tmux statusline | omerxx/catppuccin-tmux |
| tmux plugins | sensible, yank, resurrect, continuum, thumbs, fzf, fzf-url, sessionx, floax |
| Insert escape | `jj` / `jk` |

## What stayed mine

### nvim -- `lua/config/keymaps.lua`, below the divider

| Key | Action |
| --- | --- |
| `;w` | Add all missing imports |
| `;W` | Code action menu (n + v) |
| `;a` | Rename symbol |
| `;g` | Go to definition |
| `;v` | Hover docs |
| `;q` | Comment line / selection |
| `;f` `;r` `;t` `;;` `;e` `;s` `;c` | Telescope: files, grep, help, resume, diagnostics, symbols, calls |
| `\\` | Buffers |
| `sf` | oil.nvim centered float + preview |
| `<leader>t` | neo-tree left sidebar |
| `lg` | Lazygit (snacks) |
| `<C-j>` | Next diagnostic |
| `ss` `sv` | Split horizontal / vertical |
| `sh` `sj` `sk` `sl` | Move between splits |
| `te` `<Tab>` `<S-Tab>` | New tab / next / prev |
| `x` `<Leader>p/P/c/C/d/D` | Register-safe edits |
| `+` `-` `dw` `<C-a>` | Increment, decrement, delete word back, select all |

### tmux -- `my-keys.conf`, sourced last

Prefix stays **`C-t`** (his is `C-a`).

| Key | Action |
| --- | --- |
| `y` | Claude Code popup |
| `i` / `I` | IDE layout / split 30% |
| `g` | Lazygit popup |
| `h j k l` | Move pane; `H J K L` resize |
| `\|` `-` | Splits keeping path |
| `n` `]` `[` | New window, next, prev |
| `r` `o` `e` | Reload, open in Finder, kill other panes |
| `X` `Q` | Close other windows / kill session |

### His tmux keys that still work

`o` sessionx · `p` floax · `s`/`v` splits · `z` zoom · `S` choose-session ·
`K` clear · `,`/`.`/`-`/`=` resize

## Files

```
nvim/lua/config/keymaps.lua     his 4 lines, then mine below the divider
nvim/lua/plugins/colorscheme.lua  catppuccin (mine -- he sets it via lazyvim.json)
nvim/lua/plugins/explorer.lua     oil.nvim (mine -- LazyVim has no oil)
tmux/tmux.conf                   his, with my prefix + sessionx paths
tmux/my-keys.conf                mine
tmux/tmux.reset.conf             his, verbatim
```
