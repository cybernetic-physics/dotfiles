# dot_config/shell/welcome/sparkz.sh
# Lightning-bolt welcome banner for the GB10 / DGX-Spark node.
# Reads the live stack pins (CUDA / driver / CUTLASS) so the banner mirrors
# what Claude Code prints on SessionStart.

sparkz_welcome() {
    # Live stack info — silent on hosts where these tools/paths are missing.
    local _cuda _drv _ctl
    _cuda=$(nvcc --version 2>/dev/null | grep -oP 'release \K[0-9.]+' | head -1)
    _drv=$(nvidia-smi --query-gpu=driver_version --format=csv,noheader 2>/dev/null | head -1)
    _ctl=$(basename "$(ls -1 /home/sparkz/opt/cutlass-*.PIN 2>/dev/null | head -1)" .PIN | sed 's/cutlass-//')
    [ -z "$_cuda" ] && _cuda="—"
    [ -z "$_drv" ]  && _drv="—"
    [ -z "$_ctl" ]  && _ctl="—"

    echo ""
    # Z-shape lightning bolt — yellow core, cyan outer arc, white flash mid-jog.
    echo -e "\033[38;5;226m                ⠀⠀⠀⢀⣀⣀⣀⡀⠀⠀⠀⠀\033[0m"
    echo -e "\033[38;5;226m                ⠀⢀⣴⣾⣿⣿⠿⠋⠀⠀⠀⠀\033[0m"
    echo -e "\033[38;5;220m                ⢠⣾⣿⣿⠟⠋⠁⠀⠀⠀⠀⠀\033[0m"
    echo -e "\033[38;5;220m               ⣰⣿⣿⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀\033[0m"
    echo -e "\033[38;5;208m              ⣰⣿⣿⠟⠁⠀⢀⣀⣀⣀⣀⡀⠀⠀\033[0m"
    echo -e "\033[38;5;255m             ⣰⣿⣿⡟⠁⠀\033[38;5;51m⣰⣾⣿⣿⠿⠟⠋\033[0m"
    echo -e "\033[38;5;255m            ⠘⠛⠛⠛⠁⢀\033[38;5;51m⣾⣿⣿⡿⠋⠁\033[0m"
    echo -e "\033[38;5;51m                  ⢠⣿⣿⡿⠋⠀⠀⠀⠀⠀\033[0m"
    echo -e "\033[38;5;51m                 ⣰⣿⣿⠟⠁⠀⠀⠀⠀⠀⠀\033[0m"
    echo -e "\033[38;5;39m                ⣰⣿⡿⠋⠀⠀⠀⠀⠀⠀⠀⠀\033[0m"
    echo -e "\033[38;5;39m               ⢠⣿⠟⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀\033[0m"
    echo -e "\033[38;5;39m              ⠈⠁⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀⠀\033[0m"
    echo ""
    echo -e "\033[38;5;51m  ╔═══════════════════════════════════════════════════╗\033[0m"
    echo -e "\033[38;5;51m  ║\033[38;5;255m   \"If you want to find the secrets of the        \033[38;5;51m║\033[0m"
    echo -e "\033[38;5;51m  ║\033[38;5;255m    universe, think in terms of energy,           \033[38;5;51m║\033[0m"
    echo -e "\033[38;5;51m  ║\033[38;5;255m    frequency and vibration.\"                     \033[38;5;51m║\033[0m"
    echo -e "\033[38;5;51m  ║\033[38;5;226m                          - Nikola Tesla          \033[38;5;51m║\033[0m"
    echo -e "\033[38;5;51m  ╚═══════════════════════════════════════════════════╝\033[0m"
    echo ""
    echo -e "\033[38;5;226m  ⚡ \033[38;5;255mOperator:\033[38;5;51m $USER\033[0m"
    echo -e "\033[38;5;226m  ⚡ \033[38;5;255mNode:    \033[38;5;51m $(hostname)\033[0m"
    echo -e "\033[38;5;226m  ⚡ \033[38;5;255mStack:   \033[38;5;51m CUDA $_cuda · GB10 $_drv · CUTLASS $_ctl\033[0m"
    echo -e "\033[38;5;226m  ⚡ \033[38;5;255mArch:    \033[38;5;51m sm_121a (Blackwell)\033[0m"
    echo ""
}

sparkz_welcome
