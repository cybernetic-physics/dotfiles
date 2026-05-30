# dotfiles

Chezmoi-managed dotfiles for multiple machines. File naming follows the
chezmoi convention: `dot_X` → `~/.X`, `private_dot_X` → `~/.X` with `0600`
mode, `empty_dot_X` → empty target, raw `private_X` → committed as-is.

## Hosts

| Hostname pattern | `HOST_THEME` | Notes |
|---|---|---|
| `freiza*`, `frieza*` | `frieza` | Origin host; purple/pink DBZ theme; Tattoy auto-launches |
| `spark-*`, `sparkz`  | `sparkz` | GB10 / DGX-Spark; electric yellow/cyan; lightning-bolt banner; CUDA env exports; Tattoy off-by-default |
| `Lucs-MacBook-Pro*`, `cuboniks*`, user `cuboniks` | `cuboniks` | macOS / Apple-Silicon; xenofeminist neon (magenta/mint/cyan); wireframe-cube banner; starship prompt; Homebrew env; Tattoy off |
| _anything else_      | `frieza` (fallback) | |

> **cuboniks** = anagram of *Nicolas Bourbaki*, the pseudonymous math
> collective devoted to abstraction & rigour — adopted as the name of the
> [Laboria Cuboniks](https://laboriacuboniks.net) xenofeminist collective.
> The palette is acid/alien neon to match.

## How per-host theming works

`.bashrc`, `.zshrc`, and `.profile` all source these in order:

```
~/.config/shell/host-detect.sh         # sets $HOST_THEME and $TATTOY_AUTOLAUNCH
~/.config/shell/hosts/$HOST_THEME.env.sh   # host-specific env vars (CUDA, …)
~/.config/shell/themes/$HOST_THEME.{bash,zsh}   # palette + PS1/PROMPT
~/.config/shell/welcome/$HOST_THEME.sh    # ASCII banner
~/.config/shell/tattoy-launcher.sh        # opt-in tattoy auto-exec
```

To add a new machine `<foo>`:
1. Add a case in `dot_config/shell/host-detect.sh`.
2. Create `dot_config/shell/themes/foo.bash` (+ `.zsh`).
3. Create `dot_config/shell/welcome/foo.sh`.
4. (optional) Create `dot_config/shell/hosts/foo.env.sh` for host env.
5. Create `dot_config/tmux/themes/foo.conf` and add an `if-shell` branch
   in `dot_tmux.conf`.
6. Create `dot_vim/colors/private_foo.vim` (and mirror to
   `private_dot_config/nvim/colors/`). Update the host gate in
   `private_dot_vimrc` if airline/gitgutter/rainbow colors need tuning.
7. Create `dot_config/git/themes/foo.gitconfig`. `host-detect.sh`
   keeps `~/.config/git/theme.gitconfig` pointed at the matching
   `themes/${HOST_THEME}.gitconfig` (included from `~/.gitconfig`).

## Keybinding / customization references

- [private_FRIEZA_KEYBINDINGS.md](./private_FRIEZA_KEYBINDINGS.md) — full
  shared keybinding reference (tmux, vim/neovim, git, shell aliases).
- [private_SPARKZ_KEYBINDINGS.md](./private_SPARKZ_KEYBINDINGS.md) —
  sparkz-only additions (GB10 env, Claude Code agents, Tattoy status).
- [private_CUBONIKS_KEYBINDINGS.md](./private_CUBONIKS_KEYBINDINGS.md) —
  cuboniks-only additions (macOS env, starship/rio/zed, brew zsh plugins,
  extra vim plugins).

## Claude Code (`dot_claude/`)

The committed `dot_claude/settings.json` is sparkz-flavored — it includes the
GB10/CUTLASS env block, ~60-entry Bash allowlist, destructive-command guard
hook (PreToolUse on Bash), and the GPU-aware status line. On non-GB10 hosts
the env vars are inert (just unused) and the destructive-cmd hook is host-agnostic.

Heavy-customization assets also shipped here:
- `statusline.sh` — `time | branch | load | cpu | mem | gpu` one-liner.
- `agents/` — `kernel-orchestrator`, `cuda-compile-sentinel`,
  `cutlass-kernel-reviewer`, `nsight-triager` (GB10 / sm_121a aware).
- `output-styles/terse-power-user.md` — no-preamble, no-summary output style.
- `CLAUDE.md` — global user context (hardware pins, project pointers).

## Tattoy

`private_dot_config/tattoy/` ships the rainbow GLSL compositor config and
shaders. Auto-launch is host-gated via `$TATTOY_AUTOLAUNCH` (set in
`host-detect.sh`); sparkz is opted out. To run manually on any host:
`tattoy`.
