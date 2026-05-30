# dot_config/shell/themes/cuboniks.zsh
# Xenofeminist neon palette for zsh on the macOS / Apple-Silicon node.
#
# cuboniks = anagram of "Nicolas Bourbaki" (Laboria Cuboniks, the xenofeminist
# collective). The aesthetic: acid/alien neon — abstraction made luminous.
#
# Unlike frieza/sparkz (raw PROMPT), this host drives its prompt with starship
# (~/.config/starship.toml carries the matching neon palette). The zsh
# syntax-highlighting / autosuggestion styles below complete the look.

# --- Canonical CUBONIKS palette (truecolor) ---
CUBO_MAGENTA="#E040FB"   # primary  — electric magenta
CUBO_MINT="#00FFAA"      # success  — acid mint
CUBO_CYAN="#00E5FF"      # info     — alien cyan
CUBO_PINK="#FF80FF"      # accent   — hot pink
CUBO_YELLOW="#FFEA00"    # warn     — electric yellow
CUBO_RED="#FF1744"       # error    — alert red
CUBO_VIOLET="#6A1B9A"    # subtle   — deep violet
export CUBO_MAGENTA CUBO_MINT CUBO_CYAN CUBO_PINK CUBO_YELLOW CUBO_RED CUBO_VIOLET

# --- ls / grep / less colour ---
export CLICOLOR=1
export LSCOLORS="FxGxFxDxCxegedabagacad"
export GREP_COLOR='1;35'
export LESS='-R'

# --- zsh-autosuggestions (Homebrew) ---
if [ -r /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh ]; then
    source /opt/homebrew/share/zsh-autosuggestions/zsh-autosuggestions.zsh
    ZSH_AUTOSUGGEST_HIGHLIGHT_STYLE='fg=#6A1B9A'
fi

# --- zsh-syntax-highlighting (Homebrew) — neon token palette ---
if [ -r /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh ]; then
    source /opt/homebrew/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh
    typeset -A ZSH_HIGHLIGHT_STYLES
    ZSH_HIGHLIGHT_STYLES[default]='fg=#00FFAA'
    ZSH_HIGHLIGHT_STYLES[unknown-token]='fg=#FF1744,bold'
    ZSH_HIGHLIGHT_STYLES[reserved-word]='fg=#E040FB,bold'
    ZSH_HIGHLIGHT_STYLES[suffix-alias]='fg=#00E5FF'
    ZSH_HIGHLIGHT_STYLES[global-alias]='fg=#00E5FF'
    ZSH_HIGHLIGHT_STYLES[precommand]='fg=#FFEA00,bold'
    ZSH_HIGHLIGHT_STYLES[commandseparator]='fg=#FF00FF'
    ZSH_HIGHLIGHT_STYLES[autodirectory]='fg=#00B0FF,underline'
    ZSH_HIGHLIGHT_STYLES[path]='fg=#00B0FF'
    ZSH_HIGHLIGHT_STYLES[path_pathseparator]='fg=#FF00FF'
    ZSH_HIGHLIGHT_STYLES[globbing]='fg=#FFEA00'
    ZSH_HIGHLIGHT_STYLES[history-expansion]='fg=#E040FB'
    ZSH_HIGHLIGHT_STYLES[command-substitution-quoted]='fg=#69F0AE'
    ZSH_HIGHLIGHT_STYLES[process-substitution]='fg=#69F0AE'
    ZSH_HIGHLIGHT_STYLES[single-hyphen-option]='fg=#FF80FF'
    ZSH_HIGHLIGHT_STYLES[double-hyphen-option]='fg=#FF80FF'
    ZSH_HIGHLIGHT_STYLES[back-quoted-argument]='fg=#69F0AE'
    ZSH_HIGHLIGHT_STYLES[single-quoted-argument]='fg=#FFEA00'
    ZSH_HIGHLIGHT_STYLES[double-quoted-argument]='fg=#FFEA00'
    ZSH_HIGHLIGHT_STYLES[dollar-quoted-argument]='fg=#FFEA00'
    ZSH_HIGHLIGHT_STYLES[comment]='fg=#6A1B9A,italic'
    ZSH_HIGHLIGHT_STYLES[arg0]='fg=#00FFAA,bold'
fi

# --- starship prompt (neon palette in ~/.config/starship.toml) ---
# Falls back to a minimal neon PROMPT if starship isn't installed.
if command -v starship >/dev/null 2>&1; then
    eval "$(starship init zsh)"
else
    autoload -U colors && colors
    PROMPT="%F{171}╭─%f%F{45}[%n%F{207}@%f%F{45}%m]%f %F{39}%~%f
%F{171}╰─%f%F{49}❯%f "
fi
