# Cheatsheet

Leader key: `<Space>`

## Navigation & Files

| Key | Mode | Description |
|-----|------|-------------|
| `<Space>pv` | n | Open file tree (netrw) |
| `<Space>pf` | n | Telescope: find files |
| `<Space>pb` | n | Telescope: open buffers |
| `<Space>pg` | n | Telescope: git-tracked files |
| `<Space>pl` | n | Telescope: live grep |
| `<Space>ps` | n | Telescope: grep string (prompt) |
| `<Space>?`  | n | which-key: show buffer-local keymaps |

## Motion

| Key | Mode | Description |
|-----|------|-------------|
| `h` `j` `k` `l` | n/v | Left / down / up / right |
| `w` / `b` | n/v | Next / previous word (start) |
| `e` / `ge` | n/v | Next / previous word (end) |
| `W` / `B` / `E` | n/v | Same as above but WORD (whitespace-delimited) |
| `0` / `^` / `$` | n/v | Start of line / first non-blank / end of line |
| `gg` / `G` | n/v | First / last line of file |
| `{` / `}` | n/v | Previous / next empty line (paragraph) |
| `%` | n/v | Jump to matching bracket/paren |
| `<C-d>` | n | Scroll half-page down, cursor centred |
| `<C-u>` | n | Scroll half-page up, cursor centred |
| `<C-f>` / `<C-b>` | n | Scroll full page forward / backward |
| `zz` / `zt` / `zb` | n | Centre / top / bottom current line in window |
| `H` / `M` / `L` | n | Jump to top / middle / bottom of visible window |
| `f<char>` / `F<char>` | n/v | Jump to next / previous `<char>` on line |
| `t<char>` / `T<char>` | n/v | Jump before next / previous `<char>` on line |
| `;` / `,` | n/v | Repeat / reverse last `f/F/t/T` |
| `''` or ` `` ` | n | Jump back to position before last jump |
| `<C-o>` / `<C-i>` | n | Older / newer position in jump list |
| `gd` (no LSP) | n | Go to local definition |
| `*` / `#` | n | Search word under cursor forward / backward |
| `n` / `N` | n | Next / prev search match, centred |

## Quickfix

| Command | Description |
|---------|-------------|
| `:copen` / `:cclose` | Open / close quickfix window |
| `:cnext` / `:cprev` | Jump to next / previous quickfix entry |
| `:cfirst` / `:clast` | Jump to first / last quickfix entry |
| `:colder` / `:cnewer` | Older / newer quickfix list (undo `:Cfilter`) |
| `:Cfilter /pat/` | Keep only quickfix entries matching `pat` |
| `:Cfilter! /pat/` | Remove quickfix entries matching `pat` |
| `:Lfilter /pat/` | Same as `:Cfilter` but for the location list |
| `:cdo {cmd}` | Run `{cmd}` on every quickfix entry (e.g. `:cdo %s/old/new/gc`) |
| `:cfdo {cmd}` | Run `{cmd}` once per file in the quickfix list (e.g. `:cfdo update` saves all) |
| `:ldo` / `:lfdo` | Same as `:cdo` / `:cfdo` but for the location list |

## Find & Replace (grug-far)

Global keymaps:

| Key | Mode | Description |
|-----|------|-------------|
| `<Space>rr` | n | Find and replace in files (grug-far) |
| `<Space>rw` | n | Replace word under cursor in files (grug-far) |
| `<Space>rr` | x | Find and replace selection in files (grug-far) |

Buffer-local keys inside the grug-far window (`<localleader>` = `\`):

| Key | Action |
|-----|--------|
| `\r` | Replace all results |
| `\s` | Sync all (write edited result lines back to files) |
| `\l` | Sync current line |
| `\q` | Send results to quickfix list |
| `\c` | Close |
| `\o` | Open location (stay in grug-far) |
| `<Enter>` | Go to location |
| `\i` | Preview location in floating window |
| `<Up>` / `<Down>` | Open prev / next location |
| `\j` / `\k` | Apply next / prev (sync + remove line) |
| `\b` | Abort running search/replace |
| `\t` / `\a` | Open / add search history |
| `\f` | Refresh search |
| `\e` | Swap engine (ripgrep / ast-grep) |
| `\x` | Swap replacement interpreter (plain / lua / vimscript) |
| `<Tab>` / `<S-Tab>` | Cycle input fields |
| `g?` | Help |

Tips:

- Type `<qflist>` in the **Paths** input to limit search/replace to files in the quickfix list (e.g. sent from Telescope with `<C-q>`).
- Deleting result lines excludes them from Replace / Sync All.
- Results show an inline before→after diff of the replacement (`showReplaceDiff` is on by default).
- Exclude directories with negated ripgrep globs: put `!**/node_modules/**` (one per line) in **Files Filter**, or `--glob=!**/dist/**` in **Flags**. `.gitignore` is respected automatically, so only add non-ignored dirs.
- Hidden files (e.g. `.github/`) are searched by default — grug-far is configured with `--hidden --glob=!.git/`, same as Telescope.

## Editing

| Key | Mode | Description |
|-----|------|-------------|
| `i` / `a` | n | Insert before / after cursor |
| `I` / `A` | n | Insert at start / end of line |
| `o` / `O` | n | Open new line below / above |
| `s` / `S` | n | Substitute character / line |
| `r<char>` | n | Replace character under cursor |
| `~` | n | Toggle case of character |
| `u` / `<C-r>` | n | Undo / redo |
| `.` | n | Repeat last change |
| `x` / `X` | n | Delete character forward / backward |
| `dd` / `D` | n | Delete line / to end of line |
| `cc` / `C` | n | Change line / to end of line |
| `yy` / `Y` | n | Yank line |
| `p` / `P` | n | Paste after / before cursor |
| `>>` / `<<` | n | Indent / dedent line |
| `>` / `<` | v | Indent / dedent selection |
| `=` | v | Auto-indent selection |
| `J` | n | Join line below (cursor stays put) |
| `J` | v | Move selected lines down |
| `K` | v | Move selected lines up |
| `<Space>p` | x | Paste over selection without yanking |
| `<Space>y` | n/v | Yank to system clipboard |
| `<Space>Y` | n | Yank line to system clipboard |
| `<Space>D` | n/v | Delete without overwriting register |
| `<C-c>` | i | Escape to normal mode |
| `<C-s>` | n | Save current file (force) |
| `<Space>s` | n | Replace word under cursor (file-wide) |
| `<Space>x` | n | Make current file executable |
| `<Space>bd` | n | Delete buffer, keep window |
| `<Space>qq` | n | Quit all windows |
| `Q` | n | Disabled (no-op) |

## Text Objects

| Key | Mode | Description |
|-----|------|-------------|
| `iw` / `aw` | o/x | Inner / around word |
| `iW` / `aW` | o/x | Inner / around WORD |
| `is` / `as` | o/x | Inner / around sentence |
| `ip` / `ap` | o/x | Inner / around paragraph |
| `i(` / `a(` | o/x | Inner / around parentheses (also `ib`/`ab`) |
| `i[` / `a[` | o/x | Inner / around brackets |
| `i{` / `a{` | o/x | Inner / around braces (also `iB`/`aB`) |
| `i"` / `a"` | o/x | Inner / around double quotes |
| `i'` / `a'` | o/x | Inner / around single quotes |
| `` i` `` / `` a` `` | o/x | Inner / around backticks |
| `it` / `at` | o/x | Inner / around HTML/XML tag |
| `ig` | o/x | Select git hunk (gitsigns) |

## Visual Mode

| Key | Mode | Description |
|-----|------|-------------|
| `v` / `V` / `<C-v>` | n | Character / line / block visual mode |
| `gv` | n | Re-select last visual selection |
| `o` | v | Move cursor to other end of selection |
| `u` / `U` | x | Lowercase / uppercase selection |

## Windows & Tabs

| Key | Mode | Description |
|-----|------|-------------|
| `<C-w>s` / `<C-w>v` | n | Split window horizontal / vertical |
| `<C-w>h/j/k/l` | n | Move focus to left/down/up/right window |
| `<C-w>H/J/K/L` | n | Move window to far left/down/up/right |
| `<C-w>=` | n | Equalise window sizes |
| `<C-w>q` | n | Close current window |
| `<C-w>o` | n | Close all windows except current |
| `<C-w>+` / `<C-w>-` | n | Increase / decrease window height |
| `<C-w>>` / `<C-w><` | n | Increase / decrease window width |
| `gt` / `gT` | n | Next / previous tab |
| `:tabnew` | — | Open new tab |

## Folds

| Key | Mode | Description |
|-----|------|-------------|
| `za` | n | Toggle fold under cursor |
| `zo` / `zc` | n | Open / close fold |
| `zR` / `zM` | n | Open all / close all folds |
| `zj` / `zk` | n | Move to next / previous fold |

## Marks & Registers

| Key | Mode | Description |
|-----|------|-------------|
| `m<letter>` | n | Set mark at cursor |
| `'<letter>` | n | Jump to mark line |
| `` `<letter> `` | n | Jump to mark exact position |
| `"<register>` | n | Use named register for next yank/delete/paste |
| `"0p` | n | Paste from yank register (survives deletions) |
| `"+p` / `"*p` | n | Paste from system / selection clipboard |
| `:reg` | — | List all registers |

## Macros

| Key | Mode | Description |
|-----|------|-------------|
| `q<letter>` | n | Start recording macro into register |
| `q` | n | Stop recording |
| `@<letter>` | n | Play macro |
| `@@` | n | Repeat last played macro |
| `<number>@<letter>` | n | Play macro N times |

## Command Line

| Key | Mode | Description |
|-----|------|-------------|
| `:` | n | Enter command mode |
| `/` / `?` | n | Search forward / backward |
| `<C-r><C-w>` | c | Insert word under cursor into command line |
| `<Up>` / `<Down>` | c | Navigate command history |
| `q:` | n | Open command history window |
| `q/` | n | Open search history window |

## Terminal

| Key | Mode | Description |
|-----|------|-------------|
| `<Esc>` | t | Return to normal mode |
| `<A-[>` | t | Send literal Escape key to terminal |

## Surround (mini.surround)

| Key | Mode | Description |
|-----|------|-------------|
| `ys<motion><char>` | n | Add surrounding |
| `yss<char>` | n | Surround current line |
| `S<char>` | x | Surround visual selection |
| `ds<char>` | n | Delete surrounding |
| `cs<old><new>` | n | Change surrounding |

## LSP

| Key | Mode | Description |
|-----|------|-------------|
| `gd` | n | Go to definition |
| `gD` | n | Go to declaration |
| `gS` | n | Go to definition in vertical split |
| `K` | n | Hover documentation |
| `<C-k>` | n | Signature help |
| `<Space>ca` | n | Code action |
| `<Space>cr` | n | Rename symbol |
| `<Space>cf` | n/v | Format buffer (conform.nvim) |
| `<Space>lo` | n | Organize imports |
| `<Space>ld` | n | LSP: definitions (Telescope) |
| `<Space>lr` | n | LSP: references (Telescope) |
| `<Space>lt` | n | LSP: type definitions (Telescope) |
| `<Space>ls` | n | LSP: document symbols (Telescope) |
| `<Space>lw` | n | LSP: workspace symbols (Telescope) |
| `<Space>li` | n | LSP: implementations (Telescope) |

## Diagnostics

| Key | Mode | Description |
|-----|------|-------------|
| `]d` | n | Jump to next diagnostic |
| `[d` | n | Jump to previous diagnostic |
| `<Space>dd` | n | Show line diagnostics (float) |
| `<Space>dc` | n | Show cursor diagnostics (float) |
| `<Space>dl` | n | Open diagnostic list (loclist) |

## Git (gitsigns)

| Key | Mode | Description |
|-----|------|-------------|
| `]h` | n | Next git hunk |
| `[h` | n | Previous git hunk |
| `<Space>gi` | n | Preview hunk inline |
| `<Space>gs` | n | Stage hunk |
| `<Space>gr` | n | Reset hunk |
| `<Space>gS` | n | Stage buffer |
| `<Space>gR` | n | Reset buffer |
| `<Space>gb` | n | Blame current line |
| `<Space>gl` | n | Blame current line (alias) |
| `<Space>gd` | n | Diff against last commit |
| `<Space>gg` | n | Open LazyGit |
| `ig` | o/x | Text object: select git hunk |

## Toggles

| Key | Mode | Description |
|-----|------|-------------|
| `<Space>tb` | n | Toggle inline git blame |
| `<Space>tw` | n | Toggle word diff |
| `<Space>tg` | n | Toggle git signs |
| `<Space>tf` | n | Toggle format on save (current buffer) |
| `<Space>u`  | n | Toggle undotree |

## Harpoon

| Key | Mode | Description |
|-----|------|-------------|
| `<Space>ha` | n | Add current file to harpoon list |
| `<Space>he` | n | Edit harpoon list (quick menu) |
| `<Space>hl` | n | List harpoon files in Telescope |
| `<Space>1`–`6` | n | Jump to harpoon file 1–6 |
| `<Space>hp` | n | Harpoon: previous file |
| `<Space>hn` | n | Harpoon: next file |

## AI (opencode.nvim)

| Key | Mode | Description |
|-----|------|-------------|
| `<Space>oa` | n/x | Ask opencode (sends selection/context) |
| `<Space>om` | n/x | Select opencode action |
| `<Space>or` | n/x | Add range to opencode (operator) |
| `<Space>ol` | n | Add current line to opencode |
| `<Space>oc` | n | Cycle opencode agent forward |
| `<Space>oC` | n | Cycle opencode agent backward |
| `<Space>ou` | n | Scroll opencode panel up |
| `<Space>od` | n | Scroll opencode panel down |
| `<Space>oi` | n | Interrupt opencode session |

## AI Session Management (opencode.nvim)

| Key | Mode | Description |
|-----|------|-------------|
| `<Space>oss` | n | List opencode sessions |
| `<Space>osn` | n | Create new opencode session |
| `<Space>osu` | n | Undo opencode session changes |
| `<Space>osr` | n | Redo opencode session changes |

## Debugging (nvim-dap)

| Key | Mode | Description |
|-----|------|-------------|
| `<Space>cc` | n | Debug: continue / start session |
| `<Space>cn` | n | Debug: step over |
| `<Space>ci` | n | Debug: step into |
| `<Space>co` | n | Debug: step out |
| `<Space>cb` | n | Debug: toggle breakpoint |
| `<Space>cB` | n | Debug: conditional breakpoint |
| `<Space>cX` | n | Debug: clear all breakpoints |
| `<Space>ct` | n | Debug: terminate session |
| `<Space>ce` | n | Debug: open REPL |
