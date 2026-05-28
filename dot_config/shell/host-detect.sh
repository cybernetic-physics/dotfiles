# dot_config/shell/host-detect.sh
# Sets $HOST_THEME based on hostname. Sourced from .bashrc / .zshrc / .profile.
# Add new machines here and drop matching files into themes/, welcome/, hosts/.

case "$(hostname -s 2>/dev/null || hostname)" in
    spark-*|sparkz|*-spark)  HOST_THEME=sparkz ;;
    freiza*|frieza*)         HOST_THEME=frieza ;;
    *)                       HOST_THEME=frieza ;;   # fallback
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
