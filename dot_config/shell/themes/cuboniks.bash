# dot_config/shell/themes/cuboniks.bash
# Xenofeminist neon palette + PS1 for bash on the macOS / Apple-Silicon node.
# Prefers starship if installed; otherwise a hand-rolled neon prompt.

export CLICOLOR=1
export LSCOLORS="FxGxFxDxCxegedabagacad"

if command -v starship >/dev/null 2>&1; then
    eval "$(starship init bash)"
else
    force_color_prompt=yes

    # 256-color approximations of the CUBONIKS palette
    # Magenta 177 | Mint 49 | Cyan 45 | Pink 213 | Yellow 226 | Violet 54
    CUBO_MAGENTA='\[\033[38;5;177m\]'
    CUBO_MINT='\[\033[38;5;49m\]'
    CUBO_CYAN='\[\033[38;5;45m\]'
    CUBO_PINK='\[\033[38;5;213m\]'
    CUBO_YELLOW='\[\033[38;5;226m\]'
    CUBO_VIOLET='\[\033[38;5;54m\]'
    RESET='\[\033[0m\]'

    parse_git_branch() {
        git branch 2>/dev/null | sed -e '/^[^*]/d' -e 's/* \(.*\)/ ◈\1/'
    }
    parse_git_status() {
        local status; status=$(git status --porcelain 2>/dev/null)
        [ -n "$status" ] && echo "*"
    }

    # ◈[user@host]─[path] ◈branch*
    # ╰─❯
    PS1="${CUBO_MAGENTA}◈${RESET}${CUBO_CYAN}[${CUBO_PINK}\u${CUBO_MAGENTA}@${CUBO_PINK}\h${CUBO_CYAN}]${RESET}${CUBO_MAGENTA}─${CUBO_CYAN}[${CUBO_MINT}\w${CUBO_CYAN}]${RESET}${CUBO_YELLOW}\$(parse_git_branch)\$(parse_git_status)${RESET}
${CUBO_MAGENTA}╰─${CUBO_MINT}❯${RESET} "
fi
