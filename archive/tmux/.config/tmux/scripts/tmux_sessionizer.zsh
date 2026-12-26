#!/usr/bin/env zsh

# Fuzzy find a directory and open it in its own tmux session (or go back to that session)
# DEPENDENCIES: tmux, fd, fzf
#
# To run this script with a shortcut, add the following to ~/.zsh_functions:
#
# 1. In the "Define widgets" section:
#
# # fuzzy find a directory and open it in a tmux session
# # DEPENDENCIES: tmux, fd, fzf
# tmux-sessionizer-widget() {
# 	~/.config/tmux/scripts/tmux_sessionizer.zsh </dev/tty # tmux needs a terminal for its input
# 	zle reset-prompt
# }
# zle -N tmux-sessionizer-widget
#
# 2. In the "Set keybinds" section. Choose the keys you prefer, '^x^t' (ctrl+x, then ctrl+t) is only
# an example. To see if some keys are already used, run: bindkey '^x^t'
#
# bindkey '^x^t' tmux-sessionizer-widget

dirs_to_search=(
	~/config_manager
	~/dev
)

dir_path=$(fd --type d . "${dirs_to_search[@]}" | fzf)

# exit the script if no directory was selected
[[ -z $dir_path ]] && exit 0

# get the session name by taking the base name of the selected directory path
# and replacing any dots(.) with underscores (_)
session_name=$(basename "$dir_path" | tr . _)

# check if a tmux session with the given session name already exists
if tmux has-session -t $session_name 2> /dev/null; then
	# if currently inside another tmux session then switch else attach
	if [[ $TMUX ]]; then
		tmux switch-client -t $session_name
	else
		tmux attach-session -t $session_name
	fi
else
	if [[ $TMUX ]]; then
		# need to create a new detached session, specified by -d flag, if already inside another tmux session
		# -c flag specifies which directory should the new tmux session be opened in
		tmux new-session -ds $session_name -c "$dir_path"
		tmux switch-client -t $session_name
	else
		tmux new-session -s $session_name -c "$dir_path"
	fi
fi
