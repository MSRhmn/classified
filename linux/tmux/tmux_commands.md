# tmux Notes

The default prefix is `Ctrl+b`. Press the prefix, release it, then press the second key.

## Sessions

```bash
tmux new -s dev      # Start a named session
tmux ls              # List sessions
tmux attach -t dev   # Attach to the named session
tmux attach          # Attach to the most recently used session
```

Press `Ctrl+b`, then `d` to detach while leaving the session running.

## Panes

```text
Ctrl+b, then %       split into side-by-side panes (vertical divider)
Ctrl+b, then "       split into stacked panes (horizontal divider)
Ctrl+b, then arrow   move focus between panes
```
