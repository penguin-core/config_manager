# Configure command history
HISTFILE="$HOME/.zsh_history"
HISTSIZE=100000
SAVEHIST=50000

setopt HIST_IGNORE_ALL_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_REDUCE_BLANKS
setopt SHARE_HISTORY
setopt EXTENDED_HISTORY

# Configure tab completion (must be initialized before fzf and plugins)
autoload -Uz compinit && compinit
zstyle ':completion:*' matcher-list '' 'm:{a-z}={A-Z}' # exact match first, then ignore case
zstyle ':completion:*' menu select # pick from the list with arrow keys

# Load fzf keybinds and completion
# DEPENDENCIES: fzf
source <(fzf --zsh)

# Load prompt, aliases and functions
source ~/.zsh_prompt
source ~/.aliases
source ~/.zsh_functions

# Load plugins (syntax highlighting must be sourced last)
# DEPENDENCIES: homebrew, zsh-autosuggestions, zsh-syntax-highlighting
source "$HOMEBREW_PREFIX/share/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "$HOMEBREW_PREFIX/share/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

# Add directories to path (-U drops duplicate entries)
# llvm comes first, so that clang is the one from homebrew instead of apple's
# DEPENDENCIES: llvm
typeset -U path PATH
export PATH="$HOMEBREW_PREFIX/opt/llvm/bin:$PATH:$HOME/.local/bin"
