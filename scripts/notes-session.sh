#!/usr/bin/env bash
# Create a "notes" session with a named window per notes directory that exists.
# Safe to re-run: windows that are already open are left alone.
notes=(
  "Work:$HOME/Documents/notes/work"
  "Personal:$HOME/Documents/notes/personal"
)

for entry in "${notes[@]}"; do
  name=${entry%%:*}
  dir=${entry#*:}
  [ -d "$dir" ] || continue

  if ! tmux has-session -t =notes 2>/dev/null; then
    tmux new-session -d -s notes -n "$name" -c "$dir"
  elif ! tmux list-windows -t =notes -F '#{window_name}' | grep -qx "$name"; then
    tmux new-window -t =notes: -n "$name" -c "$dir"
  fi
  tmux select-pane -t "=notes:=$name" -T "$name"
done
