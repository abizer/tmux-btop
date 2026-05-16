# tmux-btop

A TPM plugin that opens [btop](https://github.com/aristocratos/btop) in a
dedicated, reusable tmux window — modeled directly on
[tmux-neolazygit](https://github.com/AngryMorrocoy/tmux-neolazygit).

## Layout

- `btop.tmux` — TPM entry point; binds `prefix + <key>` (default `B`,
  overridable via the `@open-btop` tmux option).
- `scripts/open-btop.sh` — opens or refocuses a `BT-<origin-pane-id>` window
  running `btop`. One window per origin pane; re-invoking from the same pane
  refocuses rather than spawning.
- `scripts/helpers.sh` — `get_tmux_option` wrapper that supplies a default
  when the option is unset.

## Conventions

- Mirror the neolazygit script style (bash, `set`-free, small helpers).
- `*.tmux` files are loaded via `run-shell`, not `source-file` (the latter
  parses them as tmux config and chokes on shell syntax).
- Window-name scheme `BT-<pane_id stripped of %>` — keep prefix short so it
  reads cleanly in the status line.

## Testing

Spin up an isolated server to avoid disturbing the user's tmux session:

```bash
tmux -L btop-test new-session -d -s t -x 200 -y 50
tmux -L btop-test run-shell "$PWD/btop.tmux"
tmux -L btop-test list-keys | grep open-btop
tmux -L btop-test kill-server
```
