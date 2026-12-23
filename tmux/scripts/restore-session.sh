#!/usr/bin/env bash
set -euo pipefail

STATE_FILE="${TMUX_STATE_FILE:-$HOME/.config/tmux/.tmux-session-state}"

contains_item() {
  local needle="$1"
  shift
  local item
  for item in "$@"; do
    [[ "$item" == "$needle" ]] && return 0
  done
  return 1
}

get_map_val() {
  local key="$1"
  shift
  local entry
  for entry in "$@"; do
    if [[ "${entry%%=*}" == "$key" ]]; then
      printf '%s\n' "${entry#*=}"
      return 0
    fi
  done
  return 1
}

save_sessions() {
  if ! tmux info &>/dev/null; then
    echo "No active tmux server." >&2
    exit 1
  fi

  mkdir -p "$(dirname "$STATE_FILE")"
  local tmp_file="${STATE_FILE}.tmp"

  tmux list-panes -a -F $'#{session_name}\t#{window_index}\t#{window_name}\t#{pane_index}\t#{pane_current_path}\t#{window_layout}' |
    LC_ALL=C sort -t$'\t' -k1,1 -k2,2n -k4,4n >"$tmp_file"

  mv "$tmp_file" "$STATE_FILE"
  echo "Saved tmux state to $STATE_FILE"
}

restore_sessions() {
  if [[ ! -f "$STATE_FILE" ]]; then
    echo "No state file found at $STATE_FILE" >&2
    exit 1
  fi

  local existing_sessions=()
  if tmux info &>/dev/null; then
    while IFS= read -r s; do
      [[ -n "$s" ]] && existing_sessions+=("$s")
    done < <(tmux list-sessions -F "#{session_name}")
  fi

  local window_ids=()     # entries: "session:win_idx=@id"
  local window_layouts=() # entries: "session:win_idx=layout"

  while IFS=$'\t' read -r session win_idx win_name pane_idx pane_path win_layout || [[ -n "${session:-}" ]]; do
    session="${session%$'\r'}"
    win_layout="${win_layout%$'\r'}"

    [[ -z "${session:-}" || -z "${win_idx:-}" ]] && continue
    if ((${#existing_sessions[@]} > 0)) && contains_item "$session" "${existing_sessions[@]}"; then
      continue
    fi

    win_name="${win_name:-shell}"
    pane_path="${pane_path:-$HOME}"
    [[ -d "$pane_path" ]] || pane_path="$HOME"

    local win_key="${session}:${win_idx}"
    local win_id=""

    if ! tmux has-session -t "=${session}" 2>/dev/null; then
      win_id="$(tmux new-session -d -P -F "#{window_id}" -s "$session" -n "$win_name" -c "$pane_path")"
      window_ids+=("${win_key}=${win_id}")
    elif ! win_id="$(get_map_val "$win_key" "${window_ids[@]+"${window_ids[@]}"}")"; then
      win_id="$(tmux new-window -d -P -F "#{window_id}" -t "=${session}" -n "$win_name" -c "$pane_path")"
      window_ids+=("${win_key}=${win_id}")
    else
      tmux split-window -d -t "$win_id" -c "$pane_path"
    fi

    if [[ -n "${win_layout:-}" ]]; then
      window_layouts+=("${win_key}=${win_layout}")
    fi
  done <"$STATE_FILE"

  local entry win_key layout target
  for entry in "${window_layouts[@]+"${window_layouts[@]}"}"; do
    win_key="${entry%%=*}"
    layout="${entry#*=}"
    target="$(get_map_val "$win_key" "${window_ids[@]+"${window_ids[@]}"}")" || continue
    tmux select-layout -t "$target" "$layout" 2>/dev/null || true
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
