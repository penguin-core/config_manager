# Load rust environment
# DEPENDENCIES: rust (optional, skipped if not installed)
if [[ -f "$HOME/.cargo/env" ]]; then
	source "$HOME/.cargo/env"
fi

# Set default editor
# DEPENDENCIES: neovim
export EDITOR="nvim"

# Keep the default (emacs) keys, because zsh switches to vi keys when EDITOR contains "vi"
# this must run before /etc/zshrc, which sets up home, end and delete
if [[ -o interactive ]]; then
	bindkey -e
fi
