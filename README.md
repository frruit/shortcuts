# shortcuts

A keyboard shortcut cheat sheet for the [fish](https://fishshell.com) shell.
`shortcuts` shows your personal list of shortcuts in [fzf](https://github.com/junegunn/fzf);
start typing to filter it.

```
Shortcuts> screen
  screen   Ctrl+A D    Detach (session keeps running)
  screen   Ctrl+A C    New window
  screen   Ctrl+A "    Window list
  ...
```

## Features

- `shortcuts` shows all entries. Type to filter, Esc or Enter closes.
- `shortcuts screen` opens the list pre-filtered for "screen".
- `shortcuts -e` opens the list in your editor (`$VISUAL`, `$EDITOR`, otherwise `nano`/`vi`).
- `keys` is a short alias that does the same as `shortcuts`.
- **F1** opens the cheat sheet anywhere in the shell, vi mode included.

## My environment

This project is part of the setup I use on all my machines. The bundled shortcut list
is written for exactly this environment:

| Part | What I use |
|---|---|
| Distributions | [Pop!_OS](https://system76.com/pop/) and [CachyOS](https://cachyos.org) |
| Desktop | [COSMIC](https://system76.com/cosmic) (tiling, workspaces, `Super` shortcuts) |
| Terminal | COSMIC Terminal (tabs, splits) |
| Shell | [fish](https://fishshell.com) with [fisher](https://github.com/jorgebucaran/fisher), the [tide](https://github.com/IlanCosman/tide) prompt and [fzf.fish](https://github.com/PatrickF1/fzf.fish) |
| CLI tools on every machine | [fzf](https://github.com/junegunn/fzf), [bat](https://github.com/sharkdp/bat), [fd](https://github.com/sharkdp/fd), [screen](https://www.gnu.org/software/screen/), [dysk](https://github.com/Canop/dysk) |

Setting up a new machine:

```fish
# Pop!_OS
sudo apt install fish fzf bat fd-find screen dysk git
mkdir -p ~/.local/bin
ln -s /usr/bin/batcat ~/.local/bin/bat    # Debian/Ubuntu ship bat as batcat
ln -s /usr/bin/fdfind ~/.local/bin/fd     # ... and fd as fdfind

# CachyOS
sudo pacman -S fish fzf bat fd screen dysk git

# Both: make fish the login shell, then install the fish plugins
chsh -s (command -v fish)
curl -sL https://raw.githubusercontent.com/jorgebucaran/fisher/main/functions/fisher.fish | source \
    && fisher install jorgebucaran/fisher ilancosman/tide@v6 patrickf1/fzf.fish
```

The `fzf` entries in the list (`Ctrl+R`, `Ctrl+Alt+F`, …) come from fzf.fish, the `desktop`
and `terminal` entries from COSMIC. On another setup, just edit the list (`shortcuts -e`).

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

Blank lines and lines starting with `#` are ignored. The bundled list covers fzf, fish,
the terminal and desktop (COSMIC) and screen, see [My environment](#my-environment).

To use a different file, set `SHORTCUTS_FILE`:

```fish
set -Ux SHORTCUTS_FILE ~/Documents/my-shortcuts.txt
```

## License

[MIT](LICENSE)
