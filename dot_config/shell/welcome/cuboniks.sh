# dot_config/shell/welcome/cuboniks.sh
# Welcome banner for the macOS / Apple-Silicon node (cuboniks).
# Theme: Laboria Cuboniks — the xenofeminist collective whose name is an
# anagram of "Nicolas Bourbaki" (the pseudonymous math collective devoted to
# abstraction & rigour). ASCII: a neon wireframe cube (CUBO-).
# Palette: magenta 177 · pink 213 · cyan 45 · mint 49 · yellow 226 · violet 54

cuboniks_welcome() {
    local m='\033[38;5;177m'  # magenta
    local p='\033[38;5;213m'  # pink
    local c='\033[38;5;45m'   # cyan
    local g='\033[38;5;49m'   # mint
    local y='\033[38;5;226m'  # yellow
    local v='\033[38;5;141m'  # soft violet
    local w='\033[38;5;255m'  # white
    local r='\033[0m'

    echo ""
    # Neon isometric wireframe cube — abstraction made luminous.
    echo -e "          ${m}┌───────────────┐${r}"
    echo -e "         ${p}╱${c}               ${p}╱${m}│${r}"
    echo -e "        ${p}╱${c}               ${p}╱ ${m}│${r}"
    echo -e "       ${p}╱${c}               ${p}╱  ${m}│${r}"
    echo -e "      ${c}┌───────────────┐${g}   │${r}"
    echo -e "      ${c}│${v}   ◈ ⬡ ◈ ⬡ ◈   ${c}│${g}   │${r}"
    echo -e "      ${c}│${w}   C U B O ${p}·${w} N   ${c}│${g}   ┘${r}"
    echo -e "      ${c}│${w}   I K S ${p}·${w} ∎     ${c}│${g}  ╱${r}"
    echo -e "      ${c}│${v}   ⬡ ◈ ⬡ ◈ ⬡   ${c}│${g} ╱${r}"
    echo -e "      ${c}│${v}               ${c}│${g}╱${r}"
    echo -e "      ${c}└───────────────┘${r}"
    echo ""
    echo -e "  ${m}╔═══════════════════════════════════════════════════╗${r}"
    echo -e "  ${m}║${w}   \"If nature is unjust, change nature!\"           ${m}║${r}"
    echo -e "  ${m}║${v}    — Laboria Cuboniks, Xenofeminist Manifesto    ${m}║${r}"
    echo -e "  ${m}╚═══════════════════════════════════════════════════╝${r}"
    echo ""
    echo -e "  ${m}◈ ${w}Operator: ${c}$USER${r}"
    echo -e "  ${m}◈ ${w}Node:     ${c}$(hostname -s 2>/dev/null || hostname)${r}"
    echo -e "  ${m}◈ ${w}Theme:    ${c}cuboniks ${p}· ${v}xenofeminist abstraction${r}"
    echo -e "  ${m}◈ ${w}Anagram:  ${c}Nicolas Bourbaki${r}"
    echo -e "  ${m}◈ ${w}Stack:    ${c}macOS ${p}· ${c}arm64 ${p}· ${c}$(uname -r 2>/dev/null)${r}"
    echo ""
}

cuboniks_welcome
