#!/usr/bin/env zsh

# Dependencies: fd, fzf

dirs_to_search=(
	~/Desktop
	~/Downloads
	~/Documents
)

selected_path=$(fd . "${dirs_to_search[@]}" | fzf)

if [[ -n "$selected_path" ]]; then
	open "$selected_path"
fi

