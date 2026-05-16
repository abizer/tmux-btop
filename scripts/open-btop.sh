#!/usr/bin/env bash

openBtop() {
  local ORIGIN_PANE
  ORIGIN_PANE="$(tmux display-message -p "#D")"

  local CURRENT_PATH
  CURRENT_PATH="$(tmux display-message -p -t "$ORIGIN_PANE" "#{pane_current_path}")"

  local WINDOW_NAME
  WINDOW_NAME="BT-${ORIGIN_PANE//%/}"

  # check exist window
  if tmux list-windows -F "#{window_name}" | grep -Fxq "$WINDOW_NAME"; then
    # switch to window
    tmux select-window -t "$WINDOW_NAME"
  else
    # else create new window running btop
    tmux neww -n "$WINDOW_NAME" -c "$CURRENT_PATH" \
      -e BTOP_ORIGIN_PANE="$ORIGIN_PANE" \
      btop
  fi
}

openBtop
