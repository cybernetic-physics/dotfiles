# dot_config/shell/host-detect.sh
# Sets $HOST_THEME based on hostname. Sourced from .bashrc / .zshrc / .profile.
# Add new machines here and drop matching files into themes/, welcome/, hosts/.

case "$(hostname -s 2>/dev/null || hostname)" in
    spark-*|sparkz|*-spark)              HOST_THEME=sparkz ;;
    cuboniks*|Lucs-MacBook-Pro*|luc-*)   HOST_THEME=cuboniks ;;
    freiza*|frieza*)                     HOST_THEME=frieza ;;
    *)
        # Username fallback: this Mac's login user is `cuboniks`.
        if [ "${USER:-}" = cuboniks ]; then
            HOST_THEME=cuboniks
        else
            HOST_THEME=frieza   # fallback
        fi
        ;;
esac
export HOST_THEME

# Hosts on which the Tattoy rainbow compositor auto-launches.
# sparkz is intentionally NOT in this list (the GPU box runs heavy
# CUDA/profiler workloads and Tattoy adds compositor overhead).
case "$HOST_THEME" in
    frieza) TATTOY_AUTOLAUNCH=1 ;;
    *)      TATTOY_AUTOLAUNCH=0 ;;
esac
export TATTOY_AUTOLAUNCH

# Keep ~/.config/git/theme.gitconfig pointed at the host's theme file.
# Sourced from ~/.gitconfig via [include]; silent if the source is missing.
__git_theme_src="$HOME/.config/git/themes/${HOST_THEME}.gitconfig"
__git_theme_link="$HOME/.config/git/theme.gitconfig"
if [ -r "$__git_theme_src" ]; then
    if [ ! -L "$__git_theme_link" ] || [ "$(readlink "$__git_theme_link")" != "$__git_theme_src" ]; then
        ln -sfn "$__git_theme_src" "$__git_theme_link" 2>/dev/null || true
    fi
fi
unset __git_theme_src __git_theme_link
