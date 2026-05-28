# ══════════════════════════════════════════════════════════════════════════════
#   SPARKZ — GB10 / DGX-SPARK NODE REFERENCE
#   "If you want to find the secrets of the universe, think in terms of
#    energy, frequency and vibration." — Nikola Tesla
# ══════════════════════════════════════════════════════════════════════════════

```
                ⠀⠀⠀⢀⣀⣀⣀⡀⠀⠀⠀⠀
                ⠀⢀⣴⣾⣿⣿⠿⠋⠀⠀⠀⠀
                ⢠⣾⣿⣿⠟⠋⠁⠀⠀⠀⠀⠀
               ⣰⣿⣿⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀
              ⣰⣿⣿⠟⠁⠀⢀⣀⣀⣀⣀⡀⠀⠀
             ⣰⣿⣿⡟⠁⠀⣰⣾⣿⣿⠿⠟⠋
            ⠘⠛⠛⠛⠁⢀⣾⣿⣿⡿⠋⠁
                  ⢠⣿⣿⡿⠋⠀⠀⠀⠀⠀
                 ⣰⣿⣿⠟⠁⠀⠀⠀⠀⠀⠀
                ⣰⣿⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀
               ⢠⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀
              ⠈⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀
```

This file is the sparkz counterpart to `private_FRIEZA_KEYBINDINGS.md`. Most
keybindings (tmux, vim/neovim, git shortcuts, shell aliases) are identical
across hosts — see FRIEZA for the canonical reference. This file documents
**only** the sparkz-specific additions.

---

## TABLE OF CONTENTS

1. [Host-specific Environment](#host-specific-environment)
2. [GB10 / CUDA Workflow](#gb10--cuda-workflow)
3. [Claude Code Customization](#claude-code-customization)
4. [Tattoy Status (off by default)](#tattoy-status-off-by-default)
5. [Why sparkz Differs from frieza](#why-sparkz-differs-from-frieza)

---

## Host-specific Environment

Set automatically by `~/.config/shell/hosts/sparkz.env.sh` (sourced from
`.bashrc`/`.zshrc`/`.profile` once `host-detect.sh` resolves `$HOST_THEME=sparkz`):

| Variable | Value |
|---|---|
| `CUDA_HOME` / `CUDA_PATH` | `/usr/local/cuda` |
| `CUTLASS_PATH` | `/home/sparkz/opt/cutlass-4.4.2` |
| `CUTLASS_INCLUDE_DIR` | `$CUTLASS_PATH/include` |
| `CMAKE_CUDA_ARCHITECTURES` | `121a` |
| `TORCH_CUDA_ARCH_LIST` | `12.1a` |
| `PATH` | `$CUDA_HOME/bin` prepended |
| `LD_LIBRARY_PATH` | `$CUDA_HOME/lib64` prepended |

---

## GB10 / CUDA Workflow

```bash
nvidia-smi                          # GPU status (cc 12.1, Blackwell)
nvcc --version                      # CUDA 13.2.78
ncu  --version                      # Nsight Compute 2026.1.1
nsys --version                      # Nsight Systems 2025.6.3
ls /home/sparkz/opt/cutlass-*.PIN   # pinned CUTLASS version receipt
```

Target arch for every kernel: `sm_121a`
(`-arch=sm_121a`, `CMAKE_CUDA_ARCHITECTURES=121a`).

---

## Claude Code Customization

Files in `dot_claude/` (chezmoi → `~/.claude/`):

| File | Purpose |
|---|---|
| `settings.json` | GB10 env, ~60-entry Bash allowlist, destructive-cmd PreToolUse hook, statusLine, terse output style, xhigh effort |
| `statusline.sh` | `HH:MM date \| branch \| load \| cpu GHz+°C \| mem \| gpu util%/W/°C/MHz` |
| `CLAUDE.md` | Global user context — hardware/toolchain pins, active projects, kernel reference docs |
| `agents/kernel-orchestrator.md` | Top-level kernel-work coordinator (opus) |
| `agents/cuda-compile-sentinel.md` | nvcc/clang failure triage (sonnet) |
| `agents/cutlass-kernel-reviewer.md` | CUTLASS 4.4.2 API correctness (sonnet) |
| `agents/nsight-triager.md` | ncu/nsys profile triage (sonnet) |
| `output-styles/terse-power-user.md` | Active output style |

Destructive-command guard (PreToolUse on Bash) blocks:
`git push --force`, `git reset --hard`, `git clean -f*`, `git branch -D`,
`rm -rf /`, `rm -rf /home/sparkz`, `rm -rf *`, `mkfs`, `dd if=`.

---

## Tattoy Status (off by default)

`~/.config/tattoy/` ships **with** the rainbow GLSL compositor config so it's
available — `tattoy` from the command line works — but `host-detect.sh`
exports `TATTOY_AUTOLAUNCH=0` for sparkz, so interactive shells do not
auto-launch it. Rationale: Tattoy intercepts every shell-child terminal write
and adds compositor overhead; on a node that's frequently running
`ncu --replay-mode kernel` or full bf16/fp4 training profiles, this is
noticeable and confuses tooling that introspects the terminal.

To turn it on for the current shell:

```bash
unset TATTOY_DISABLE
TATTOY_AUTOLAUNCH=1
exec tattoy
```

Or permanently for this host: change `host-detect.sh` (sparkz → 1).

---

## Why sparkz Differs from frieza

| Concern | frieza | sparkz |
|---|---|---|
| Theme | Purple/pink (DBZ) | Electric yellow/cyan (storm) |
| ASCII | Frieza face | Lightning bolt (Z-shape) |
| Welcome labels | Emperor / Planet / Power Level | Operator / Node / Stack / Arch |
| Quote | Lord Frieza | Nikola Tesla |
| Tattoy auto-launch | yes | no (config available; manual) |
| CUDA / CUTLASS env | — | exported per-host |
| Claude Code GB10 agents | — | shipped under `dot_claude/agents/` |
| git identity | `luc@sanative.ai` | (override per-host if needed; current machine uses `luc@forgotten.name`) |
