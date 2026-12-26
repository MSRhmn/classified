# shfmt Notes

`shfmt` formats shell scripts. Replace example file paths before running commands.

```bash
shfmt script.sh            # Print formatted output without changing the file
shfmt -w script.sh          # Format a file in place
shfmt -w .                  # Format shell files in the current directory tree
shfmt -i 2 -w script.sh     # Use two-space indentation
shfmt -d script.sh          # Show formatting differences
shfmt -l .                  # List files that need formatting
shfmt -s -w script.sh       # Simplify code while formatting
shfmt -i 2 -ci -w script.sh # Use two-space indentation and indent switch cases
```
