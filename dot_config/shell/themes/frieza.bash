# dot_config/shell/themes/frieza.bash
# Frieza purple/pink/white palette + PS1. Sourced from .bashrc.

force_color_prompt=yes

FRIEZA_PURPLE='\[\033[38;5;135m\]'
FRIEZA_DARK='\[\033[38;5;93m\]'
FRIEZA_VIOLET='\[\033[38;5;54m\]'
FRIEZA_WHITE='\[\033[38;5;255m\]'
FRIEZA_PINK='\[\033[38;5;213m\]'
FRIEZA_MAGENTA='\[\033[38;5;201m\]'
RESET='\[\033[0m\]'

parse_git_branch() {
    git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ \1/'
}
parse_git_status() {
    local status; status=$(git status --porcelain 2>/dev/null)
    [ -n "$status" ] && echo "*"
}

PS1="${FRIEZA_PURPLE}┌──${RESET}${FRIEZA_PINK}[${FRIEZA_WHITE}\u${FRIEZA_PURPLE}@${FRIEZA_WHITE}\h${FRIEZA_PINK}]${RESET}${FRIEZA_PURPLE}─${FRIEZA_PINK}[${FRIEZA_DARK}\w${FRIEZA_PINK}]${RESET}${FRIEZA_MAGENTA}\$(parse_git_branch)\$(parse_git_status)${RESET}
${FRIEZA_PURPLE}└─${FRIEZA_PINK}\$${RESET} "
