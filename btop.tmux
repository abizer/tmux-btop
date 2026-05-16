#!/usr/bin/env bash
CURRENT_DIR="$( cd "$( dirname "${BASH_SOURCE[0]}" )" && pwd )"

source "$CURRENT_DIR/scripts/helpers.sh"

default_key_bindings_openbtop="B"
tmux_option_open_btop="@open-btop"


set_open_btop_key_bindings () {
	local key_bindings=$(get_tmux_option "$tmux_option_open_btop" "$default_key_bindings_openbtop")
	local key
	for key in $key_bindings; do
		tmux bind "$key" run "$CURRENT_DIR/scripts/open-btop.sh"
	done
}

main () {
    set_open_btop_key_bindings
}

main
