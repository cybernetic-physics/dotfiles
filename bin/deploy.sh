#!/usr/bin/env bash
# bin/deploy.sh — minimal chezmoi-compatible deployer
# Walks the source tree and maps chezmoi name prefixes to $HOME paths:
#   dot_X         -> .X           (0644)
#   private_dot_X -> .X           (0600)
#   empty_dot_X   -> .X (empty)   (0644)
#   private_X     -> X            (0600)
# Skips: .git, README.md, bin/, any name starting with `.`
#
# Existing target files are backed up to:
#   ~/dotfile-backups/<UTC timestamp>/<relative path>
# (only on the first overwrite per run; idempotent re-runs add nothing new).
#
# Usage:
#   bin/deploy.sh                # full tree -> $HOME
#   bin/deploy.sh dot_bashrc     # only that path
#   bin/deploy.sh -n             # dry-run

set -euo pipefail
SRC_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
DST_ROOT="$HOME"
BACKUP_ROOT="$HOME/dotfile-backups/$(date -u +%Y%m%dT%H%M%SZ)"
DRY_RUN=0
[ "${1:-}" = "-n" ] && { DRY_RUN=1; shift; }

translate_name() {
    case "$1" in
        dot_*)         echo ".${1#dot_}" ;;
        empty_dot_*)   echo ".${1#empty_dot_}" ;;
        private_dot_*) echo ".${1#private_dot_}" ;;
        private_*)     echo "${1#private_}" ;;
        *)             echo "$1" ;;
    esac
}

mode_for() {
    case "$1" in
        private_*)     echo 0600 ;;
        *)             echo 0644 ;;
    esac
}

backup_if_exists() {
    local target=$1 rel=${1#$DST_ROOT/}
    if [ -e "$target" ] || [ -L "$target" ]; then
        local bdst="$BACKUP_ROOT/$rel"
        [ "$DRY_RUN" = 1 ] && { echo "  backup: $rel"; return; }
        mkdir -p "$(dirname "$bdst")"
        [ -e "$bdst" ] || cp -a "$target" "$bdst"
    fi
}

deploy_file() {
    local src=$1 target=$2 mode=$3
    backup_if_exists "$target"
    if [ "$DRY_RUN" = 1 ]; then
        echo "  write : ${target#$HOME/} (mode $mode)"
        return
    fi
    mkdir -p "$(dirname "$target")"
    if [[ "$(basename "$src")" == empty_dot_* ]]; then
        : > "$target"
    else
        cp "$src" "$target"
    fi
    chmod "$mode" "$target"
}

walk() {
    local src=$1 dst=$2
    local entry name target_name target sub_mode
    for entry in "$src"/* "$src"/.[!.]*; do
        [ -e "$entry" ] || continue
        name=$(basename "$entry")
        case "$name" in
            .git|.gitignore|README.md|bin) continue ;;
        esac
        target_name=$(translate_name "$name")
        target="$dst/$target_name"
        sub_mode=$(mode_for "$name")
        if [ -d "$entry" ]; then
            walk "$entry" "$target"
        else
            deploy_file "$entry" "$target" "$sub_mode"
        fi
    done
}

# Optional sub-path filter: bin/deploy.sh dot_bashrc dot_config/shell ...
if [ $# -gt 0 ]; then
    for arg in "$@"; do
        src="$SRC_ROOT/$arg"
        [ -e "$src" ] || { echo "no such source: $arg"; exit 1; }
        rel_dst="$DST_ROOT"
        # rebuild target path with translated names along the relative path
        IFS='/' read -ra parts <<<"$arg"
        for p in "${parts[@]}"; do
            rel_dst="$rel_dst/$(translate_name "$p")"
        done
        if [ -d "$src" ]; then
            walk "$src" "$rel_dst"
        else
            # ${parts[-1]} needs bash 4+; macOS ships bash 3.2 — index explicitly.
            deploy_file "$src" "$rel_dst" "$(mode_for "${parts[$((${#parts[@]}-1))]}")"
        fi
    done
else
    walk "$SRC_ROOT" "$DST_ROOT"
fi

[ "$DRY_RUN" = 1 ] || echo "Backups at: $BACKUP_ROOT"
