# ══════════════════════════════════════════════════════════════════════════════
#   CUBONIKS — macOS / APPLE-SILICON NODE REFERENCE
#   "If nature is unjust, change nature!"
#    — Laboria Cuboniks, Xenofeminist Manifesto (0x1D)
# ══════════════════════════════════════════════════════════════════════════════

```
            ┌───────────────┐
           ╱               ╱│
          ╱               ╱ │
         ┌───────────────┐  │
         │   C U B O N   │  │
         │   I K S  ◈ ∎  │  ┘
         │               │ ╱
         └───────────────┘╱
```

`cuboniks` is an anagram of **Nicolas Bourbaki** (the pseudonymous French
math collective devoted to abstraction, generality and rigour), adopted by the
**Laboria Cuboniks** xenofeminist collective. The theme palette is acid/alien
neon to match — *abstraction made luminous*.

This file is the cuboniks counterpart to `private_FRIEZA_KEYBINDINGS.md`. The
shared keybindings (tmux, vim/neovim, git shortcuts, shell aliases) are
**identical across hosts** — see FRIEZA for the canonical reference. This file
documents **only** the cuboniks-specific additions.

---

## TABLE OF CONTENTS

1. [Theme & Palette](#theme--palette)
2. [Host-specific Environment](#host-specific-environment)
3. [Prompt & Terminal](#prompt--terminal)
4. [Extra Vim Pimp](#extra-vim-pimp)
5. [Why cuboniks Differs from frieza / sparkz](#why-cuboniks-differs)

---

## Theme & Palette

| Role | Hex | cterm | Name |
|---|---|---|---|
| primary | `#E040FB` | 177 | electric magenta |
| success | `#00FFAA` | 49  | acid mint |
| info    | `#00E5FF` | 45  | alien cyan |
| accent  | `#FF80FF` | 213 | hot pink |
| warn    | `#FFEA00` | 226 | electric yellow |
| error   | `#FF1744` | 197 | alert red |
| subtle  | `#6A1B9A` | 54  | deep violet |

Exported as `$CUBO_MAGENTA … $CUBO_VIOLET` by
`~/.config/shell/themes/cuboniks.zsh` for use in scripts.

---

## Host-specific Environment

Set automatically by `~/.config/shell/hosts/cuboniks.env.sh` once
`host-detect.sh` resolves `$HOST_THEME=cuboniks`:

| Source | What it provides |
|---|---|
| `/opt/homebrew/bin/brew shellenv` | Homebrew (Apple-Silicon) PATH/MANPATH |
| `~/.cargo/env`, `~/.local/bin/env` | Rust / uv (Astral) |
| `~/.elan/bin` | Lean toolchain |
| `~/.lmstudio/bin` | LM Studio CLI (`lms`) |
| `~/.local/bin` | Antigravity CLI / user-local bins |

Host detection: `hostname -s` matches `Lucs-MacBook-Pro*` / `cuboniks*`, or the
login user is `cuboniks`. `TATTOY_AUTOLAUNCH=0` (no compositor on macOS).

---

## Prompt & Terminal

- **Prompt:** [starship](https://starship.rs) — `~/.config/starship.toml`
  carries the neon palette (magenta `╭─`/`╰─` frame, mint `❯`, cyan dirs).
  cuboniks is the only host that uses starship instead of a raw `PROMPT`.
- **zsh plugins** (Homebrew): `zsh-autosuggestions` + `zsh-syntax-highlighting`
  with the full neon token map (see `themes/cuboniks.zsh`).
- **Terminal:** [Rio](https://rioterm.com) — `~/.config/rio/config.toml`
  (Departure Mono, `neon` theme, macOS glass blur, NativeTab, Metal backend).
- **Editor (GUI):** Zed — `~/.config/zed/settings.json` (carries the SSH host
  definitions for `sparkz` / `freiza` remote projects).

---

## Extra Vim Pimp

cuboniks adds these plugins on top of the shared vim setup (all host-agnostic;
they ship for every host but were added during the cuboniks build):

| Plugin | Purpose | Key |
|---|---|---|
| `mhinz/vim-startify` | Dashboard with host-themed cube header + recent files | (on `vim` with no args) |
| `junegunn/goyo.vim` + `limelight.vim` | Distraction-free zen mode w/ dimmed paragraphs | `<leader>z` |
| `psliwka/vim-smoothie` | Animated smooth scrolling for `<C-d>` / `<C-u>` | — |
| `ap/vim-css-color` | Inline `#hex` / `rgb()` colour swatches (great with neon) | — |
| `tpope/vim-repeat` | `.` repeats plugin maps (surround, commentary) | `.` |
| `wellle/targets.vim` | Richer text objects (`ci,`, `da)`, seeking) | — |
| `andymass/vim-matchup` | Better `%`, highlight matching blocks, offscreen popup | `%` |

Colorscheme `cuboniks` (truecolor + 256-color) is selected automatically via
`$HOST_THEME`; airline theme is `deus`; rainbow brackets / gitgutter / ALE
signs all use the neon palette. After first deploy run `:PlugInstall`.

First-time install on a fresh machine:

```bash
vim +PlugInstall +qall          # install all vim plugins headless
```

---

## Why cuboniks Differs

| Concern | frieza | sparkz | cuboniks |
|---|---|---|---|
| OS | Linux | Linux (GB10) | macOS (arm64) |
| Theme | Purple/pink DBZ | Electric storm | Xenofeminist neon |
| ASCII | Frieza face | Lightning bolt | Wireframe cube |
| Quote | Lord Frieza | Nikola Tesla | Laboria Cuboniks |
| Prompt | oh-my-zsh `strug` | raw PS1/PROMPT | **starship** |
| Welcome labels | Emperor/Planet/Power | Operator/Node/Stack | Operator/Node/Theme/Anagram/Stack |
| Tattoy | auto-launch | off (manual) | off (not installed) |
| git HTTPS auth | cache helper | cache helper | **`gh` credential helper** |
