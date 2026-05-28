# dot_config/shell/tattoy-launcher.sh
# Auto-launch the Tattoy rainbow compositor over interactive shells, but only
# on hosts where $TATTOY_AUTOLAUNCH=1 (set by host-detect.sh).
#
# Skips:
#   - non-TTY contexts (Claude Code tool runs, scripts, pipes)
#   - inside tmux / screen / emacs
#   - TERM=dumb
#   - re-entry (TATTOY_ACTIVE already set)
# Escape hatch: TATTOY_DISABLE=1 to force off.
#
# Tattoy is intentionally NOT auto-launched on sparkz (heavy CUDA / profiler
# workloads), but the config under ~/.config/tattoy/ remains usable: run
# `tattoy` manually to start it, or `unset TATTOY_DISABLE && TATTOY_AUTOLAUNCH=1`
# in the current shell.

[ "${TATTOY_AUTOLAUNCH:-0}" = "1" ] || return 0
[ -n "$TATTOY_ACTIVE" ] && return 0
[ -n "$TATTOY_DISABLE" ] && return 0
[ -t 0 ] && [ -t 1 ] || return 0
[ -z "$TMUX" ] && [ -z "$STY" ] && [ -z "$INSIDE_EMACS" ] || return 0
[ "$TERM" != "dumb" ] || return 0
command -v tattoy >/dev/null 2>&1 || return 0

export TATTOY_ACTIVE=1
# Force the NVIDIA Vulkan ICD only. Mesa's freedreno/panfrost ICDs on aarch64
# try to claim the NVIDIA GPU first and fail with VK_ERROR_INCOMPATIBLE_DRIVER,
# spamming stderr before the loader reaches nvidia_icd.json.
export VK_DRIVER_FILES=/usr/share/vulkan/icd.d/nvidia_icd.json
exec tattoy
