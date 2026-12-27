# shortcuts

Ein Spickzettel für Tastenkürzel in der [fish](https://fishshell.com)-Shell.
`shortcuts` zeigt deine Liste mit Tastenkürzeln in [fzf](https://github.com/junegunn/fzf) an.
Beim Tippen wird die Liste gefiltert.

```
Tastenkürzel> screen
  screen   Ctrl+A D    Abkoppeln (Sitzung läuft weiter)
  screen   Ctrl+A C    Neues Fenster
  screen   Ctrl+A "    Fensterliste
  ...
```

## Funktionen

- `shortcuts` zeigt alle Einträge. Tippen filtert, Esc oder Enter schließt.
- `shortcuts screen` öffnet die Liste schon nach „screen“ gefiltert.
- `shortcuts -e` öffnet die Liste im Editor (`$VISUAL`, `$EDITOR`, sonst `nano`/`vi`).
- `keys` ist eine Kurzform und macht dasselbe wie `shortcuts`.
- Die Taste **F1** öffnet den Spickzettel überall in der Shell, auch im vi-Modus.

## Voraussetzungen

| Was | Wofür | Installation |
|---|---|---|
| **fish** 3.0 oder neuer (getestet mit 4.2) | die Shell selbst | `sudo apt install fish` · `brew install fish` |
| **fzf** 0.20 oder neuer | Anzeige und Filter | `sudo apt install fzf` · `brew install fzf` |
| **column** | richtet die Spalten aus | Linux: Paket `bsdextrautils` bzw. `util-linux` (meist schon da) · macOS: vorinstalliert |
| **git** | zum Klonen und Aktualisieren | `sudo apt install git` · `brew install git` |

## Installation

```fish
git clone https://github.com/frruit/shortscuts.git ~/projects/shortcuts
cd ~/projects/shortcuts
./install.fish
exec fish
```

Das Installationsskript legt Symlinks in deiner fish-Konfiguration an (`~/.config/fish`):

```
functions/shortcuts.fish   -> Repo
functions/keys.fish        -> Repo
conf.d/shortcuts.fish      -> Repo   (Taste F1)
shortcuts.txt              -> Repo   (die Liste)
```

Wenn dort schon gleichnamige Dateien liegen, werden sie vorher als `*.bak` gesichert.

### Varianten

```fish
./install.fish --copy        # kopieren statt verlinken, danach ist das Repo nicht mehr nötig
./install.fish --uninstall   # wieder entfernen
```

## Aktualisieren und auf mehreren Rechnern abgleichen

Bei der Symlink-Installation (Standard) bearbeitest du mit `shortcuts -e` direkt
die `shortcuts.txt` im Repo. So bringst du eine Änderung auf deine anderen Rechner:

```fish
cd ~/projects/shortcuts
git commit -am "Neue Tastenkürzel" && git push   # auf dem Rechner mit der Änderung
git pull                                         # auf den anderen Rechnern
```

## Format der Liste

Eine Zeile pro Kürzel mit drei Spalten, getrennt durch **echte Tabs** (keine Leerzeichen):

```
Bereich<TAB>Taste<TAB>Beschreibung
```

Leerzeilen und Zeilen, die mit `#` beginnen, werden übersprungen. Die mitgelieferte Liste
enthält Kürzel für fzf, fish, das Terminal, den Desktop (Pop!_OS / COSMIC) und screen.
Passe sie einfach an deine Rechner an.

Wenn du eine andere Datei verwenden willst, setzt du `SHORTCUTS_FILE`:

```fish
set -Ux SHORTCUTS_FILE ~/Dokumente/meine-kuerzel.txt
```

## Lizenz

[MIT](LICENSE)
