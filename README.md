# tmux-btop

Open [btop](https://github.com/aristocratos/btop) in a dedicated, reusable
tmux window with a single keystroke — analogous to
[tmux-neolazygit](https://github.com/AngryMorrocoy/tmux-neolazygit), but for
system monitoring instead of git.

One window per origin pane: re-pressing the binding toggles back to the
existing btop session rather than spawning a new one.

## Install

With [TPM](https://github.com/tmux-plugins/tpm):

```tmux
set -g @plugin 'abizer/tmux-btop'
```

Then `prefix + I`.

Manual:

```tmux
run-shell ~/path/to/tmux-btop/btop.tmux
```

## Use

`prefix + B` opens btop. Press it again from your origin pane to jump back to
the same btop window.

## Config

| Option       | Default | Description           |
|--------------|---------|-----------------------|
| `@open-btop` | `B`     | Key to bind under prefix |

```tmux
set -g @open-btop 'B'
```

## Requirements

- `btop` on `PATH`
- tmux 3.0+
