# dot_config/shell/themes/sparkz.bash
# Electric storm palette + PS1 for the GB10 / DGX-Spark node.

force_color_prompt=yes

# 256-color palette
# Yellow 226 = bolt core | Gold 220 = inner glow | Orange 208 = arc edge
# Cyan 51 = electric flicker | Blue 39 = storm cloud | White 255 = flash
SPARKZ_YELLOW='\[\033[38;5;226m\]'
SPARKZ_GOLD='\[\033[38;5;220m\]'
SPARKZ_ORANGE='\[\033[38;5;208m\]'
SPARKZ_CYAN='\[\033[38;5;51m\]'
SPARKZ_BLUE='\[\033[38;5;39m\]'
SPARKZ_WHITE='\[\033[38;5;255m\]'
SPARKZ_DIM='\[\033[38;5;239m\]'
RESET='\[\033[0m\]'

parse_git_branch() {
    git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ ⚡\1/'
}
parse_git_status() {
    local status; status=$(git status --porcelain 2>/dev/null)
    [ -n "$status" ] && echo "*"
}

# ⚡[user@host]─[path] ⚡branch*
# └─$
PS1="${SPARKZ_YELLOW}⚡${RESET}${SPARKZ_CYAN}[${SPARKZ_WHITE}\u${SPARKZ_YELLOW}@${SPARKZ_WHITE}\h${SPARKZ_CYAN}]${RESET}${SPARKZ_YELLOW}─${SPARKZ_CYAN}[${SPARKZ_BLUE}\w${SPARKZ_CYAN}]${RESET}${SPARKZ_GOLD}\$(parse_git_branch)\$(parse_git_status)${RESET}
${SPARKZ_YELLOW}└─${SPARKZ_CYAN}\$${RESET} "
