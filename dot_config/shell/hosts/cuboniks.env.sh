# dot_config/shell/hosts/cuboniks.env.sh
# Per-host environment for the macOS / Apple-Silicon node (cuboniks).
# Captures the bootstrap that previously lived directly in this Mac's
# ~/.zshrc / ~/.zprofile / ~/.profile so the shared rc files stay portable.

# --- Homebrew (Apple Silicon prefix) ---
if [ -x /opt/homebrew/bin/brew ]; then
    eval "$(/opt/homebrew/bin/brew shellenv)"
fi

# --- Rust / cargo, uv (Astral) ---
[ -r "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
[ -r "$HOME/.local/bin/env" ] && . "$HOME/.local/bin/env"

# --- Lean toolchain (elan) ---
[ -d "$HOME/.elan/bin" ] && case ":$PATH:" in
    *":$HOME/.elan/bin:"*) ;;
    *) PATH="$HOME/.elan/bin:$PATH" ;;
esac

# --- LM Studio CLI (lms) ---
[ -d "$HOME/.lmstudio/bin" ] && case ":$PATH:" in
    *":$HOME/.lmstudio/bin:"*) ;;
    *) PATH="$PATH:$HOME/.lmstudio/bin" ;;
esac

# --- Antigravity CLI / user-local bin (front of PATH) ---
[ -d "$HOME/.local/bin" ] && case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) PATH="$HOME/.local/bin:$PATH" ;;
esac

export PATH
