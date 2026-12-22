#!/usr/bin/env bash
set -euo pipefail

STATE_FILE="${TMUX_STATE_FILE:-$HOME/.config/tmux/.tmux-session-state}"

save_sessions() {
  if ! tmux info &>/dev/null; then
    echo "No active tmux server." >&2
    exit 1
  fi

  local tmp_file="${STATE_FILE}.tmp"
  tmux list-panes -a -F $'#{session_name}\t#{window_index}\t#{window_name}\t#{pane_index}\t#{pane_current_path}\t#{window_layout}' >"$tmp_file"
  mv "$tmp_file" "$STATE_FILE"
  echo "Saved tmux state to $STATE_FILE"
}

restore_sessions() {
  if [[ ! -f "$STATE_FILE" ]]; then
    echo "No state file found at $STATE_FILE" >&2
    exit 1
  fi

  # Track sessions already running so we don't duplicate panes in them
  declare -A existing_sessions
  if tmux info &>/dev/null; then
    while IFS= read -r s; do
      existing_sessions["$s"]=1
    done < <(tmux list-sessions -F "#{session_name}")
  fi

  declare -A created_windows
  declare -A window_layouts

  while IFS=$'\t' read -r session win_idx win_name pane_idx pane_path win_layout; do
    # Skip sessions that were already running before restore started
    [[ -n "${existing_sessions[$session]:-}" ]] && continue

    # Fall back to $HOME if the saved directory no longer exists
    [[ -d "$pane_path" ]] || pane_path="$HOME"

    local win_key="${session}:${win_idx}"

    if ! tmux has-session -t "=$session" 2>/dev/null; then
      tmux new-session -d -s "$session" -n "$win_name" -c "$pane_path"
      created_windows["$win_key"]=1
    elif [[ -z "${created_windows[$win_key]:-}" ]]; then
      tmux new-window -d -t "$win_key" -n "$win_name" -c "$pane_path"
      created_windows["$win_key"]=1
    else
      tmux split-window -d -t "$win_key" -c "$pane_path"
    fi

    window_layouts["$win_key"]="$win_layout"
  done <"$STATE_FILE"

  # Apply saved layouts after all panes in each window exist
  for win_key in "${!window_layouts[@]}"; do
    tmux select-layout -t "$win_key" "${window_layouts[$win_key]}" 2>/dev/null || true
  done

  echo "Restored tmux sessions from $STATE_FILE"
}

case "${1:-}" in
save) save_sessions ;;
restore) restore_sessions ;;
*)
  echo "Usage: $(basename "$0") {save|restore}" >&2
  exit 1
  ;;
esac
