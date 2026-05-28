# dot_config/shell/hosts/sparkz.env.sh
# Per-host environment for the GB10 / DGX-Spark node (sparkz).
# Mirrors the env block in ~/.claude/settings.json so non-Claude shells
# (and Claude tools spawned outside the project) see the same pins.

export CUDA_HOME=/usr/local/cuda
export CUDA_PATH=/usr/local/cuda
export CUTLASS_PATH=/home/sparkz/opt/cutlass-4.4.2
export CUTLASS_INCLUDE_DIR="$CUTLASS_PATH/include"
export CMAKE_CUDA_ARCHITECTURES=121a
export TORCH_CUDA_ARCH_LIST=12.1a

# Prepend CUDA bins for nvcc / ncu / nsys
case ":$PATH:" in
    *":$CUDA_HOME/bin:"*) ;;
    *) PATH="$CUDA_HOME/bin:$PATH" ;;
esac
case ":${LD_LIBRARY_PATH:-}:" in
    *":$CUDA_HOME/lib64:"*) ;;
    *) LD_LIBRARY_PATH="$CUDA_HOME/lib64${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}" ;;
esac
export PATH LD_LIBRARY_PATH

# --- sparkz-installed bootstraps preserved from the pre-dotfiles ~/.bashrc ---

# uv (Astral) path prepend
[ -r "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"

# NVIDIA AI Workbench wrapper (installed by `nvwb` setup)
[ -r "$HOME/.local/share/nvwb/nvwb-wrapper.sh" ] && . "$HOME/.local/share/nvwb/nvwb-wrapper.sh"

# nvm (Node Version Manager)
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && . "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && . "$NVM_DIR/bash_completion"
