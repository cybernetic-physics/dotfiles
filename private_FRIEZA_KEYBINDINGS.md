# ══════════════════════════════════════════════════════════════════════════════
#   FRIEZA TERMINAL EMPIRE - COMPLETE KEYBINDING REFERENCE
#   "This isn't even my final form!"
# ══════════════════════════════════════════════════════════════════════════════

```
                    ⠀⠀⠀⠀⠀⢀⣀⣀⣀⡀⠀⠀⠀⠀⠀
                 ⠀⠀⠀⣠⣴⣾⣿⣿⣿⣿⣷⣦⣄⠀⠀⠀
                 ⠀⠀⣴⣿⣿⣿⣿⣿⣿⣿⣿⣿⣿⣦⠀⠀
                 ⠀⣼⣿⣿⣿⡟⠁⠀⠀⠈⢻⣿⣿⣿⣧⠀
                 ⢰⣿⣿⣿⣿⠀⣿⣿⠀⠀⣿⣿⣿⣿⣿⡆
                 ⢸⣿⣿⣿⣿⡀⠀⠀⠀⠀⠀⠀⢀⣿⣿⣿⡇
                 ⠘⣿⣿⣿⣿⣿⣄⠀⠀⠀⠀⣠⣿⣿⣿⣿⠃
                 ⠀⠹⣿⣿⣿⣿⣿⣷⣶⣶⣾⣿⣿⣿⣿⠏⠀
                 ⠀⠀⠈⠻⣿⣿⣿⣿⣿⣿⣿⣿⣿⠟⠁⠀⠀
                 ⠀⠀⠀⠀⠈⠙⠛⠛⠛⠛⠋⠁⠀⠀⠀⠀
```

---

## TABLE OF CONTENTS

1. [Tmux Keybindings](#tmux-keybindings)
2. [Vim/Neovim Keybindings](#vimneovim-keybindings)
3. [Shell Aliases & Functions](#shell-aliases--functions)
4. [Git Shortcuts](#git-shortcuts)
5. [Quick Reference Card](#quick-reference-card)

---

# TMUX KEYBINDINGS

## Prefix Key

The prefix key has been changed from the default `Ctrl+b` to:

```
Ctrl+a
```

All tmux commands start with this prefix unless noted as "no prefix required".

---

## Session Management

| Keybinding | Action | Notes |
|------------|--------|-------|
| `tmux` | Start new session | Run from shell |
| `tmux new -s NAME` | New named session | Run from shell |
| `tmux ls` | List sessions | Run from shell |
| `tmux attach -t NAME` | Attach to session | Run from shell |
| `tmux kill-session -t NAME` | Kill session | Run from shell |
| `Ctrl+a d` | Detach from session | |
| `Ctrl+a $` | Rename session | |
| `Ctrl+a s` | List/switch sessions | Interactive picker |
| `Ctrl+a (` | Previous session | |
| `Ctrl+a )` | Next session | |

---

## Window Management

| Keybinding | Action | Notes |
|------------|--------|-------|
| `Ctrl+a c` | Create new window | Opens in current directory |
| `Ctrl+a X` | Kill current window | Capital X |
| `Ctrl+a ,` | Rename window | |
| `Ctrl+a w` | List windows | Interactive picker |
| `Ctrl+a n` | Next window | |
| `Ctrl+a p` | Previous window | |
| `Ctrl+a 0-9` | Go to window 0-9 | |
| `Shift+Left` | Previous window | No prefix required |
| `Shift+Right` | Next window | No prefix required |
| `Alt+1` | Go to window 1 | No prefix required |
| `Alt+2` | Go to window 2 | No prefix required |
| `Alt+3` | Go to window 3 | No prefix required |
| `Alt+4` | Go to window 4 | No prefix required |
| `Alt+5` | Go to window 5 | No prefix required |
| `Alt+6` | Go to window 6 | No prefix required |
| `Alt+7` | Go to window 7 | No prefix required |
| `Alt+8` | Go to window 8 | No prefix required |
| `Alt+9` | Go to window 9 | No prefix required |

---

## Pane Management

### Creating Panes

| Keybinding | Action | Notes |
|------------|--------|-------|
| `Ctrl+a \|` | Split vertically | Pipe character, creates left/right |
| `Ctrl+a -` | Split horizontally | Dash, creates top/bottom |

### Navigating Panes

| Keybinding | Action | Notes |
|------------|--------|-------|
| `Ctrl+a h` | Move to left pane | Vim style |
| `Ctrl+a j` | Move to pane below | Vim style |
| `Ctrl+a k` | Move to pane above | Vim style |
| `Ctrl+a l` | Move to right pane | Vim style |
| `Alt+Left` | Move to left pane | No prefix required |
| `Alt+Right` | Move to right pane | No prefix required |
| `Alt+Up` | Move to pane above | No prefix required |
| `Alt+Down` | Move to pane below | No prefix required |
| `Ctrl+a o` | Cycle through panes | |
| `Ctrl+a ;` | Go to last active pane | |
| `Ctrl+a q` | Show pane numbers | Press number to jump |

### Resizing Panes

| Keybinding | Action | Notes |
|------------|--------|-------|
| `Ctrl+a H` | Resize left 5 cells | Capital H, repeatable |
| `Ctrl+a J` | Resize down 5 cells | Capital J, repeatable |
| `Ctrl+a K` | Resize up 5 cells | Capital K, repeatable |
| `Ctrl+a L` | Resize right 5 cells | Capital L, repeatable |
| Mouse drag | Resize pane border | Drag the border |

### Pane Operations

| Keybinding | Action | Notes |
|------------|--------|-------|
| `Ctrl+a x` | Kill current pane | Lowercase x |
| `Ctrl+a z` | Toggle pane zoom | Fullscreen current pane |
| `Ctrl+a !` | Convert pane to window | |
| `Ctrl+a S` | Sync panes toggle | Type in all panes at once |
| `Ctrl+a {` | Swap pane left | |
| `Ctrl+a }` | Swap pane right | |
| `Ctrl+a Space` | Cycle pane layouts | |

---

## Copy Mode (Scrollback & Selection)

Enter copy mode with `Ctrl+a [`

### Navigation in Copy Mode

| Keybinding | Action |
|------------|--------|
| `k` or `Up` | Scroll up one line |
| `j` or `Down` | Scroll down one line |
| `h` or `Left` | Move cursor left |
| `l` or `Right` | Move cursor right |
| `Ctrl+u` | Scroll up half page |
| `Ctrl+d` | Scroll down half page |
| `Ctrl+b` | Scroll up full page |
| `Ctrl+f` | Scroll down full page |
| `g` | Go to top of history |
| `G` | Go to bottom of history |
| `0` | Beginning of line |
| `$` | End of line |
| `w` | Next word |
| `b` | Previous word |
| `f{char}` | Find character forward |
| `F{char}` | Find character backward |

### Searching in Copy Mode

| Keybinding | Action |
|------------|--------|
| `/` | Search forward |
| `?` | Search backward |
| `n` | Next search match |
| `N` | Previous search match |

### Selection & Copying

| Keybinding | Action |
|------------|--------|
| `v` | Start selection |
| `V` | Select entire line |
| `y` | Yank (copy) selection |
| `Escape` | Cancel/clear selection |
| `q` | Exit copy mode |

### Pasting

| Keybinding | Action |
|------------|--------|
| `Ctrl+a ]` | Paste from tmux buffer |

---

## Miscellaneous Tmux

| Keybinding | Action | Notes |
|------------|--------|-------|
| `Ctrl+a r` | Reload tmux config | Shows confirmation |
| `Ctrl+a t` | Show clock | |
| `Ctrl+a ?` | List all keybindings | |
| `Ctrl+a :` | Enter command mode | |

---

# VIM/NEOVIM KEYBINDINGS

## Leader Key

The leader key is set to:

```
Space
```

Shown as `<leader>` in keybindings below.

---

## File Navigation

### NERDTree (File Explorer)

| Keybinding | Action | Notes |
|------------|--------|-------|
| `<leader>e` | Toggle NERDTree | Space + e |
| `<leader>nf` | Find current file in tree | Space + nf |

#### Inside NERDTree

| Keybinding | Action |
|------------|--------|
| `Enter` or `o` | Open file/toggle directory |
| `go` | Preview file (cursor stays in tree) |
| `t` | Open in new tab |
| `T` | Open in new tab silently |
| `i` | Open in horizontal split |
| `gi` | Preview in horizontal split |
| `s` | Open in vertical split |
| `gs` | Preview in vertical split |
| `O` | Recursively open directory |
| `x` | Close parent directory |
| `X` | Close all child directories |
| `p` | Go to parent directory |
| `P` | Go to root |
| `K` | Go to first child |
| `J` | Go to last child |
| `r` | Refresh current directory |
| `R` | Refresh root |
| `m` | Show menu (create/delete/move) |
| `I` | Toggle hidden files |
| `q` | Close NERDTree |
| `?` | Toggle help |

### FZF (Fuzzy Finder)

| Keybinding | Action | Notes |
|------------|--------|-------|
| `Ctrl+p` | Find files | |
| `<leader>ff` | Find files | Space + ff |
| `<leader>fg` | Find git files only | Space + fg |
| `<leader>fb` | Find/switch buffers | Space + fb |
| `<leader>fr` | Ripgrep search content | Space + fr |
| `<leader>fh` | File history | Space + fh |
| `<leader>fc` | Git commits | Space + fc |

#### Inside FZF Window

| Keybinding | Action |
|------------|--------|
| `Ctrl+j` or `Ctrl+n` | Next item |
| `Ctrl+k` or `Ctrl+p` | Previous item |
| `Enter` | Open selected |
| `Ctrl+t` | Open in new tab |
| `Ctrl+x` | Open in horizontal split |
| `Ctrl+v` | Open in vertical split |
| `Escape` | Close FZF |

---

## Code Intelligence (CoC/LSP)

### Navigation

| Keybinding | Action | Notes |
|------------|--------|-------|
| `gd` | Go to definition | |
| `gy` | Go to type definition | |
| `gi` | Go to implementation | |
| `gr` | Find all references | |
| `K` | Show documentation/hover | |
| `[d` | Previous diagnostic | Error/warning |
| `]d` | Next diagnostic | Error/warning |
| `<leader>cd` | List all diagnostics | Space + cd |

### Refactoring

| Keybinding | Action | Notes |
|------------|--------|-------|
| `<leader>rn` | Rename symbol | Space + rn |
| `<leader>f` | Format selection | Space + f |
| `<leader>ca` | Code actions | Space + ca |
| `<leader>cs` | Source code actions | Space + cs |
| `<leader>qf` | Quick fix | Space + qf |

### Autocomplete

| Keybinding | Action | Notes |
|------------|--------|-------|
| `Tab` | Next completion item | In insert mode |
| `Shift+Tab` | Previous completion item | In insert mode |
| `Enter` | Accept completion | |
| `Ctrl+Space` | Trigger completion | Manual trigger |

---

## Window Management

### Navigation

| Keybinding | Action | Notes |
|------------|--------|-------|
| `Ctrl+h` | Move to left window | Works with tmux |
| `Ctrl+j` | Move to window below | Works with tmux |
| `Ctrl+k` | Move to window above | Works with tmux |
| `Ctrl+l` | Move to right window | Works with tmux |

### Splitting

| Keybinding | Action |
|------------|--------|
| `:split` or `:sp` | Horizontal split |
| `:vsplit` or `:vs` | Vertical split |
| `<leader>tt` | Terminal in horizontal split (nvim) |
| `<leader>tv` | Terminal in vertical split (nvim) |

### Resizing

| Keybinding | Action |
|------------|--------|
| `Ctrl+Up` | Increase height |
| `Ctrl+Down` | Decrease height |
| `Ctrl+Left` | Decrease width |
| `Ctrl+Right` | Increase width |

### Closing

| Keybinding | Action | Notes |
|------------|--------|-------|
| `:q` | Close window | |
| `<leader>q` | Close window | Space + q |
| `:only` | Close all other windows | |

---

## Buffer Management

| Keybinding | Action | Notes |
|------------|--------|-------|
| `Tab` | Next buffer | |
| `Shift+Tab` | Previous buffer | |
| `<leader>bn` | Next buffer | Space + bn |
| `<leader>bp` | Previous buffer | Space + bp |
| `<leader>bd` | Delete/close buffer | Space + bd |
| `:ls` | List all buffers | |
| `:b NAME` | Switch to buffer by name | Tab completion |
| `:b#` | Switch to alternate buffer | |

---

## Editing

### Basic Operations

| Keybinding | Action | Notes |
|------------|--------|-------|
| `<leader>w` | Save file | Space + w |
| `<leader>q` | Quit | Space + q |
| `<leader>x` | Save and quit | Space + x |
| `<leader>Q` | Force quit all | Space + Q |
| `<leader>h` | Clear search highlight | Space + h |
| `u` | Undo | |
| `Ctrl+r` | Redo | |
| `<leader>u` | Toggle undo tree | Visual undo history |

### Escape Shortcuts

| Keybinding | Action | Notes |
|------------|--------|-------|
| `jk` | Escape to normal mode | Fast escape |
| `kj` | Escape to normal mode | Fast escape |
| `Escape` | Exit terminal mode | Neovim only |

### Commenting (vim-commentary)

| Keybinding | Action | Notes |
|------------|--------|-------|
| `gcc` | Toggle comment on line | |
| `gc` | Toggle comment (visual) | Select then gc |
| `gcap` | Comment a paragraph | |
| `<leader>/` | Toggle comment | Space + / |

### Surround (vim-surround)

| Keybinding | Action | Example |
|------------|--------|---------|
| `cs"'` | Change surrounding " to ' | "hello" → 'hello' |
| `cs'<q>` | Change ' to <q> tags | 'hello' → <q>hello</q> |
| `ds"` | Delete surrounding " | "hello" → hello |
| `ysiw"` | Surround word with " | hello → "hello" |
| `yss)` | Surround line with () | hello → (hello) |
| `S"` | Surround selection (visual) | Select then S" |

### Moving Lines

| Keybinding | Action | Notes |
|------------|--------|-------|
| `J` (visual) | Move selection down | Select lines first |
| `K` (visual) | Move selection up | Select lines first |

### Indentation

| Keybinding | Action | Notes |
|------------|--------|-------|
| `>` (visual) | Indent selection | Stays in visual mode |
| `<` (visual) | Unindent selection | Stays in visual mode |
| `>>` | Indent current line | Normal mode |
| `<<` | Unindent current line | Normal mode |
| `=` | Auto-indent | Works with motions |
| `gg=G` | Auto-indent entire file | |

---

## Navigation & Motion

### Basic Movement

| Keybinding | Action |
|------------|--------|
| `h` | Left |
| `j` | Down |
| `k` | Up |
| `l` | Right |
| `w` | Next word start |
| `W` | Next WORD start |
| `e` | Next word end |
| `E` | Next WORD end |
| `b` | Previous word start |
| `B` | Previous WORD start |
| `0` | Beginning of line |
| `^` | First non-blank character |
| `$` | End of line |
| `gg` | First line of file |
| `G` | Last line of file |
| `{number}G` | Go to line number |
| `%` | Jump to matching bracket |

### Scrolling (Centered)

| Keybinding | Action | Notes |
|------------|--------|-------|
| `Ctrl+d` | Scroll down half page | Cursor stays centered |
| `Ctrl+u` | Scroll up half page | Cursor stays centered |
| `Ctrl+f` | Scroll down full page | |
| `Ctrl+b` | Scroll up full page | |
| `zz` | Center cursor on screen | |
| `zt` | Cursor to top of screen | |
| `zb` | Cursor to bottom of screen | |

### Search

| Keybinding | Action | Notes |
|------------|--------|-------|
| `/pattern` | Search forward | |
| `?pattern` | Search backward | |
| `n` | Next match | Stays centered |
| `N` | Previous match | Stays centered |
| `*` | Search word under cursor | Forward |
| `#` | Search word under cursor | Backward |

### EasyMotion

| Keybinding | Action | Notes |
|------------|--------|-------|
| `<leader>s` | 2-character search | Space + s, then type 2 chars |
| `<leader>j` | Jump to line below | Space + j |
| `<leader>k` | Jump to line above | Space + k |

---

## Git Integration

### Fugitive

| Command | Action |
|---------|--------|
| `:Git` or `:G` | Git status |
| `:Git add %` | Stage current file |
| `:Git commit` | Commit |
| `:Git push` | Push |
| `:Git pull` | Pull |
| `:Git blame` | Show blame |
| `:Git diff` | Show diff |
| `:Git log` | Show log |
| `:Gvdiffsplit` | Vertical diff split |

### GitGutter

| Keybinding | Action |
|------------|--------|
| `]c` | Next hunk (change) |
| `[c` | Previous hunk |
| `<leader>hp` | Preview hunk |
| `<leader>hs` | Stage hunk |
| `<leader>hu` | Undo hunk |

---

## Utilities

### Tagbar (Code Outline)

| Keybinding | Action | Notes |
|------------|--------|-------|
| `<leader>t` | Toggle tagbar | Space + t |

Inside Tagbar:
| Keybinding | Action |
|------------|--------|
| `Enter` | Jump to tag |
| `p` | Preview tag |
| `Space` | Show prototype |
| `+` | Open fold |
| `-` | Close fold |
| `*` | Open all folds |
| `=` | Close all folds |
| `q` | Close tagbar |

### Undotree

| Keybinding | Action | Notes |
|------------|--------|-------|
| `<leader>u` | Toggle undo tree | Space + u |

Inside Undotree:
| Keybinding | Action |
|------------|--------|
| `j/k` | Navigate history |
| `Enter` | Revert to state |
| `q` | Close undotree |

### Emmet (HTML/CSS)

| Keybinding | Action | Notes |
|------------|--------|-------|
| `Ctrl+y ,` | Expand abbreviation | Type then expand |

Examples:
- `div.container>ul>li*3` → nested HTML structure
- `html:5` → HTML5 boilerplate

---

## Vim Modes Reference

| Mode | How to Enter | Indicator |
|------|--------------|-----------|
| Normal | `Escape` or `jk` | -- NORMAL -- |
| Insert | `i`, `a`, `o`, etc. | -- INSERT -- |
| Visual | `v` | -- VISUAL -- |
| Visual Line | `V` | -- V-LINE -- |
| Visual Block | `Ctrl+v` | -- V-BLOCK -- |
| Command | `:` | : at bottom |
| Replace | `R` | -- REPLACE -- |

---

# SHELL ALIASES & FUNCTIONS

## Navigation

| Alias | Expands To | Description |
|-------|------------|-------------|
| `..` | `cd ..` | Go up one directory |
| `...` | `cd ../..` | Go up two directories |
| `....` | `cd ../../..` | Go up three directories |
| `c` | `clear` | Clear screen |
| `x` | `exit` | Exit shell |

## File Listing

| Alias | Expands To | Description |
|-------|------------|-------------|
| `ll` | `ls -lahF --color=auto --group-directories-first` | Detailed list |
| `la` | `ls -A --color=auto` | List all except . and .. |
| `l` | `ls -CF --color=auto` | Compact list |
| `lt` | `ls -lahFt --color=auto` | List sorted by time |
| `lS` | `ls -lahFS --color=auto` | List sorted by size |
| `tree` | `tree -C` | Colorized tree view |

## File Operations

| Alias | Expands To | Description |
|-------|------------|-------------|
| `mkdir` | `mkdir -pv` | Make directory (create parents, verbose) |
| `df` | `df -h` | Disk usage human readable |
| `du` | `du -h` | Directory size human readable |
| `free` | `free -h` | Memory usage human readable |

## Functions

### extract - Universal Archive Extractor

```bash
extract <file>
```

Automatically extracts:
- `.tar.gz`, `.tgz`
- `.tar.bz2`, `.tbz2`
- `.tar.xz`
- `.tar`
- `.gz`
- `.bz2`
- `.zip`
- `.rar`
- `.7z`
- `.Z`

### mkcd - Make Directory and Enter

```bash
mkcd <directory_name>
```

Creates a directory and immediately `cd` into it.

### bak - Quick Backup

```bash
bak <file>
```

Creates a timestamped backup: `file.bak.20231215_143022`

## Networking

| Alias | Expands To | Description |
|-------|------------|-------------|
| `myip` | `curl -s ifconfig.me && echo` | Show public IP |
| `ports` | `netstat -tulanp` | Show open ports |
| `weather` | `curl wttr.in` | Weather in terminal |

## Process Management

| Alias | Expands To | Description |
|-------|------------|-------------|
| `psg` | `ps aux \| grep -v grep \| grep -i` | Search processes |

Usage: `psg firefox`

## History

| Alias | Expands To | Description |
|-------|------------|-------------|
| `hg` | `history \| grep` | Search command history |

Usage: `hg docker`

## Shell Config

| Alias | Expands To | Description |
|-------|------------|-------------|
| `reload` | `source ~/.zshrc` | Reload shell configuration |

---

# GIT SHORTCUTS

## Aliases

| Alias | Command | Description |
|-------|---------|-------------|
| `gs` | `git status` | Show status |
| `ga` | `git add` | Stage files |
| `gc` | `git commit` | Commit |
| `gp` | `git push` | Push to remote |
| `gl` | `git pull` | Pull from remote |
| `gd` | `git diff` | Show diff |
| `gb` | `git branch` | List/manage branches |
| `gco` | `git checkout` | Switch branches |
| `glog` | `git log --oneline --graph --decorate -15` | Pretty log |

## Tmux Shortcuts

| Alias | Command | Description |
|-------|---------|-------------|
| `ta` | `tmux attach -t` | Attach to session |
| `tn` | `tmux new -s` | New named session |
| `tl` | `tmux list-sessions` | List sessions |
| `tk` | `tmux kill-session -t` | Kill session |

Usage:
```bash
tn myproject    # Create session named 'myproject'
ta myproject    # Attach to 'myproject'
tk myproject    # Kill 'myproject'
```

---

# QUICK REFERENCE CARD

## Most Used Tmux

```
Ctrl+a |        Split vertical
Ctrl+a -        Split horizontal
Ctrl+a h/j/k/l  Navigate panes
Alt+arrows      Navigate panes (no prefix)
Shift+arrows    Switch windows (no prefix)
Alt+1-9         Jump to window
Ctrl+a z        Zoom pane
Ctrl+a [        Copy mode (scroll)
Ctrl+a r        Reload config
```

## Most Used Vim

```
Space+e         Toggle file tree
Ctrl+p          Find files
Space+fr        Search in files
gd              Go to definition
K               Show docs
Space+rn        Rename symbol
gcc             Toggle comment
Space+w         Save
Space+q         Quit
Tab/Shift+Tab   Next/prev buffer
Ctrl+h/j/k/l    Navigate windows
```

## Most Used Shell

```
ll              Detailed listing
..              Go up directory
gs              Git status
glog            Git log graph
extract <file>  Extract archive
mkcd <dir>      Make and enter dir
reload          Reload shell config
```

---

# FRIEZA COLOR SCHEME REFERENCE

| Color | Hex | Usage |
|-------|-----|-------|
| Russian Violet | `#381A4C` | Darkest backgrounds |
| Eminence | `#633183` | Dark purple accents |
| Amethyst | `#9A67BD` | Primary purple |
| Pink | `#FF79C6` | Highlights, active items |
| Magenta | `#FF00FF` | Errors, emphasis |
| White | `#EFF8F3` | Text |
| Gold | `#FFD700` | Golden Frieza accents |

---

```
╔═══════════════════════════════════════════════════════════════════════════╗
║                                                                           ║
║   "I think I've been a patient man... But now it's time to deliver       ║
║    swift destruction!"                                                    ║
║                                                                           ║
║                                              - Lord Frieza                ║
║                                                                           ║
╚═══════════════════════════════════════════════════════════════════════════╝
```

---

*Generated for the Frieza Terminal Empire*
*Power Level: Over 9000!*
