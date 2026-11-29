# Keys Reference

> - **Quick access:** `keys` in a shell · `<leader>?` in Neovim
> - **Quit:** `q` in Glow · `:q` in Neovim
> - **Neovim leader:** `\` (not remapped)

## Kitty

**Modifier:** `kitty_mod` = `Ctrl+Shift`

### Windows (splits)

| Key binding | Action |
| --- | --- |
| `Ctrl+Shift+Enter` | New window (split) |
| `Ctrl+Shift+W` | Close window |
| `Ctrl+Shift+]` / `[` | Next / previous window |
| `Ctrl+Shift+1..0` | Focus window 1–10 |
| `Ctrl+Shift+F7` | Focus visible window using labels |
| `Ctrl+Shift+F` / `B` | Move window forward / backward |
| `Ctrl+Shift+F8` | Swap with window |
| `Ctrl+Shift+Backtick` | Move window to top |
| `Ctrl+Shift+R` | Resize mode: arrows or `h j k l`; `Enter` / `Esc` to finish |

### Tabs

| Key binding | Action |
| --- | --- |
| `Ctrl+Shift+T` | New tab |
| `Ctrl+Shift+Q` | Close tab |
| `Ctrl+Shift+Right` / `Left` | Next / previous tab |
| `Ctrl+Shift+.` / `,` | Move tab forward / backward |
| `Ctrl+Shift+Alt+T` | Set tab title |

### Layouts

| Key binding | Action |
| --- | --- |
| `Ctrl+Shift+L` | Cycle layouts: fat, grid, horizontal, splits, stack, tall, vertical |

### Clipboard and scrollback

| Key binding | Action |
| --- | --- |
| `Ctrl+Shift+C` / `V` | Copy / paste |
| `Ctrl+Shift+S` | Paste selection |
| `Ctrl+Shift+O` | Pass selection to program |
| `Ctrl+Shift+Up` / `Down` | Scroll one line (also `Ctrl+Shift+K` / `J`) |
| `Ctrl+Shift+PgUp` / `PgDn` | Scroll one page |
| `Ctrl+Shift+Home` / `End` | Scroll to top / bottom |
| `Ctrl+Shift+H` | Open scrollback in pager |
| `Ctrl+Shift+/` | Search scrollback |
| `Ctrl+Shift+Z` / `X` | Previous / next shell prompt |
| `Ctrl+Shift+G` | Show last command output |
| `Ctrl+Shift+E` | Open URL using hints |

### Hints and file selection

Start with `Ctrl+Shift+P`, then press one of:

| Key | Action |
| --- | --- |
| `F` | Insert selected path |
| `L` | Insert selected line |
| `W` | Insert selected word |
| `Y` | Open selected hyperlink |
| `N` | Open selected file at line number |
| `C` | Choose and insert files |

### Miscellaneous

| Key binding | Action |
| --- | --- |
| `Ctrl+Shift+F3` | Command palette: search every action |
| `Ctrl+Shift+F2` | Edit `kitty.conf` |
| `Ctrl+Shift+F5` | Reload config |
| `Ctrl+Shift+F1` | Kitty documentation |
| `Ctrl+Shift+F10` / `F11` | Maximize / fullscreen |
| `Ctrl+Shift+=` / `-` / `Backspace` | Font size up / down / reset |
| `Ctrl+Shift+U` | Unicode input |
| `Ctrl+Shift+N` | New OS window |
| `Ctrl+Shift+Esc` | Kitty shell |
| `Ctrl+Shift+Delete` | Reset terminal |

> **Configured here:** Solarized Dark, Hack Nerd Font, audio bell off, and remote
> control enabled so vim-slime can send text to kitty windows.

## Shell: zsh vi mode

| Key binding | Action |
| --- | --- |
| `Esc` | Normal mode; `i` / `a` return to insert mode |
| `v` in normal mode | Edit command line in `$EDITOR` |
| `Right` | Accept autosuggestion |
| `Tab` | Completion menu |

## Neovim

### Splits and kitty panes: smart-splits

| Key binding | Action |
| --- | --- |
| `Ctrl+H` / `J` / `K` / `L` | Move left / down / up / right between Neovim splits and kitty panes |
| `Alt+H` / `J` / `K` / `L` | Resize left / down / up / right in Neovim or kitty |
| `Ctrl+Alt+H` / `J` / `K` / `L` | Move directly from Terminal-Insert mode, including OpenCode |

### Files, search, and tree

| Key binding | Action |
| --- | --- |
| `<leader>ff` | Find files |
| `<leader>fg` | Live grep |
| `<leader>fb` | Buffers |
| `<leader>fh` | Help tags |
| `<leader>t` | Toggle file tree |
| `<leader>T` | Refresh file tree |
| `?` inside neo-tree | Show neo-tree help |

### Git hunks: gitsigns

| Key binding | Action |
| --- | --- |
| `]c` / `[c` | Next / previous hunk |
| `<leader>hs` / `<leader>hr` | Stage / reset hunk; also works in visual mode |
| `<leader>hS` / `<leader>hR` | Stage / reset buffer |
| `<leader>hp` / `<leader>hi` | Preview hunk in float / inline |
| `<leader>hb` / `<leader>hB` | Blame line / toggle line blame |
| `<leader>hd` / `<leader>hD` | Diff against index / last commit |
| `<leader>hq` / `<leader>hQ` | Quickfix: hunks in buffer / repository |
| `ih` | Hunk text object, for example `vih` or `dih` |

### Git views: diffview

| Key binding | Action |
| --- | --- |
| `<leader>gd` | Toggle all-changes view |
| `<leader>gh` | Current file history |
| `<leader>gH` | Repository history |
| `-` / `X` in file panel | Stage/unstage / discard file |

### OpenCode: Neovim plugin

| Key binding | Action |
| --- | --- |
| `<leader>ot` | Toggle OpenCode pane |
| `Ctrl+.` | Toggle OpenCode from normal or Terminal-Insert mode |
| `<leader>oA` | Toggle auto-approve; restarts pane |
| `<leader>oa` | Ask with `@this` context |
| `<leader>os` | Select prompt or context |
| `go{motion}` | Send range to OpenCode |
| `goo` | Send current line to OpenCode |
| `Alt+O` in picker | Send picked items to OpenCode |

### OpenCode: TUI scrolling and transcript

| Key binding | Action |
| --- | --- |
| `PageUp` / `PageDown` | Scroll transcript up / down one page |
| `Ctrl+Alt+U` / `D` | Scroll transcript up / down half a page |
| `Ctrl+Alt+B` / `F` | Scroll transcript up / down one page |
| `Ctrl+Y` / `E` | Scroll transcript up / down one line |
| `Home` / `End` | Go to first / last message |
| `Ctrl+Alt+E` | Move to end of prompt input (moved from `Ctrl+E`) |
| `Ctrl+X`, then `X` | Export transcript to `$EDITOR` for native scrolling, search, and yanking |

### Editing plugins

| Key binding | Action |
| --- | --- |
| `ys{motion}{char}` | Add surround |
| `cs{old}{new}` | Change surround |
| `ds{char}` | Delete surround |
| `S{char}` in visual mode | Surround selection |
| `crs` `crm` `crc` `cr-` `cru` | Coerce to snake, Mixed, camel, kebab, UPPER case |
| `]b` / `[b` | Next / previous buffer |
| `]q` / `[q` | Next / previous quickfix entry |
| `]e` / `[e` | Exchange line downward / upward |
| `]<Space>` / `[<Space>` | Add blank line below / above |
| `Ctrl+A` / `Ctrl+X` | Increment / decrement, including dates |
| `Ctrl+C Ctrl+C` | Send paragraph or selection to kitty via slime |
| `Ctrl+C v` | Reconfigure slime target (`:SlimeConfig`) |

### Completion: insert mode

| Key binding | Action |
| --- | --- |
| `Ctrl+Space` | Open completion |
| `Enter` | Confirm completion |
| `Ctrl+N` / `Ctrl+P` | Next / previous item |
| `Ctrl+E` | Cancel completion |
| `Tab` / `Shift+Tab` | Next item or snippet jump forward / backward |
| `Ctrl+J` / `Ctrl+K` | Scroll documentation down / up |

### LSP: Neovim defaults

| Key binding | Action |
| --- | --- |
| `K` | Hover documentation |
| `gO` | Document symbols |
| `Ctrl+]` | Go to definition |
| `gri` | Implementations |
| `grr` | References |
| `grn` | Rename symbol |
| `gra` | Code action |
| `Ctrl+S` in insert mode | Signature help |
| `]d` / `[d` | Next / previous diagnostic |
| `Ctrl+W d` | Diagnostic float |

> **Format on save:** Elixir with `mix format` through elixir-ls; Rust with
> `cargo fmt`.
