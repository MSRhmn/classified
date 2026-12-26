# Vim Notes

## Modes

Vim starts in Normal mode. Press `Esc` to return to Normal mode from Insert or Visual mode.

```text
i       enter Insert mode
Esc     return to Normal mode
```

## Editing

```vim
vim <file_name>   " Open an existing file or create a new buffer
:w                " Save changes
:wq               " Save and quit
:q                " Quit when there are no unsaved changes
:q!               " Quit without saving changes
A                 " Start inserting at the end of the current line
```

For block editing, press `Ctrl+v`, move through the lines, press `Shift+i`, type the text, then press `Esc`.

## Navigation

A count before a motion repeats it, for example `5j` moves down five lines.

```text
j   down one line
k   up one line
h   left one character
l   right one character
$   end of line
0   beginning of line
G   last line of file
gg  first line of file
}   next paragraph or block
{   previous paragraph or block
```
