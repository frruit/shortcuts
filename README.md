# shortcuts

A keyboard shortcut cheat sheet for the [fish](https://fishshell.com) shell.
`shortcuts` shows your personal list of shortcuts in [fzf](https://github.com/junegunn/fzf);
start typing to filter it.

```
Shortcuts> screen
  screen   Ctrl+A D    Abkoppeln (Sitzung läuft weiter)
  screen   Ctrl+A C    Neues Fenster
  screen   Ctrl+A "    Fensterliste
  ...
```

## Features

- `shortcuts` shows all entries. Type to filter, Esc or Enter closes.
- `shortcuts screen` opens the list pre-filtered for "screen".
- `shortcuts -e` opens the list in your editor (`$VISUAL`, `$EDITOR`, otherwise `nano`/`vi`).
- `keys` is a short alias that does the same as `shortcuts`.
- **F1** opens the cheat sheet anywhere in the shell, vi mode included.

## Requirements

| What | Why | Install |
|---|---|---|
| **fish** 3.0 or newer (tested with 4.2) | the shell itself | `sudo apt install fish` · `sudo pacman -S fish` · `brew install fish` |
| **fzf** 0.20 or newer | display and filtering | `sudo apt install fzf` · `sudo pacman -S fzf` · `brew install fzf` |
| **column** | aligns the columns | Linux: package `bsdextrautils` or `util-linux` (usually preinstalled) · macOS: preinstalled |
| **git** | cloning and updating | `sudo apt install git` · `sudo pacman -S git` · `brew install git` |

## Installation

```fish
git clone https://github.com/frruit/shortcuts.git ~/projects/shortcuts
cd ~/projects/shortcuts
./install.fish
exec fish
```

The installer creates symlinks in your fish configuration (`~/.config/fish`):

```
functions/shortcuts.fish   -> repo
functions/keys.fish        -> repo
conf.d/shortcuts.fish      -> repo   (F1 key binding)
shortcuts.txt              -> repo   (the list)
```

Existing files with the same names are backed up as `*.bak` first.

### Options

```fish
./install.fish --copy        # copy instead of symlink; the repo is no longer needed afterwards
./install.fish --uninstall   # remove everything again
```

## Updating and syncing between machines

With the default symlink installation, `shortcuts -e` edits `shortcuts.txt` inside the repo.
To bring a change to your other machines:

```fish
cd ~/projects/shortcuts
git commit -am "Add new shortcuts" && git push   # on the machine with the change
git pull                                         # on every other machine
```

## List format

One shortcut per line, three columns separated by **real tabs** (not spaces):

```
Area<TAB>Key<TAB>Description
```

Blank lines and lines starting with `#` are ignored. The bundled list (descriptions in German)
covers fzf, fish, the terminal, the desktop (Pop!_OS / COSMIC) and screen. Adapt it to your machines.

To use a different file, set `SHORTCUTS_FILE`:

```fish
set -Ux SHORTCUTS_FILE ~/Documents/my-shortcuts.txt
```

## License

[MIT](LICENSE)
