#!/usr/bin/env bash
# grab.sh <tmux-session-or-pane> [lines] -- print recent pane text (read only)
t="${1:?usage: grab.sh <tmux target> [lines]}"; n="${2:-300}"
tmux capture-pane -p -J -S -"$n" -t "$t" | grep -v '^\s*$' | sed 's/[[:space:]]*$//'
