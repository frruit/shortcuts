#!/usr/bin/env fish
# Installiert shortcuts in die fish-Konfiguration.
#   ./install.fish              Symlinks auf dieses Repo (Updates per git pull)
#   ./install.fish --copy       Dateien kopieren (Repo danach nicht mehr nötig)
#   ./install.fish --uninstall  Wieder entfernen

set -l repo (cd (dirname (status filename)); and pwd -P)
set -l conf ~/.config/fish
set -q __fish_config_dir; and set conf $__fish_config_dir

set -l mode link
switch "$argv[1]"
    case ''
    case --copy
        set mode copy
    case --uninstall
        set mode uninstall
    case '*'
        echo "Aufruf: ./install.fish [--copy | --uninstall]" >&2
        exit 1
end

set -l code functions/shortcuts.fish functions/keys.fish conf.d/shortcuts.fish
set -l list shortcuts.txt

if test $mode = uninstall
    for f in $code
        if test -L $conf/$f; or test -f $conf/$f
            rm $conf/$f; and echo "Entfernt: $conf/$f"
        end
    end
    # Die Liste nur entfernen, wenn sie ein Link ins Repo ist; eigene Kopien bleiben
    if test -L $conf/$list
        rm $conf/$list; and echo "Entfernt: $conf/$list"
    else if test -f $conf/$list
        echo "Behalten: $conf/$list (eigene Kopie, bei Bedarf selbst löschen)"
    end
    functions -e shortcuts keys __shortcuts_bind_f1 2>/dev/null
    exit 0
end

mkdir -p $conf/functions $conf/conf.d

function __shortcuts_put --argument-names src dst mode
    if test -L $dst
        rm $dst
    else if test -e $dst
        mv $dst $dst.bak; and echo "Gesichert: $dst -> $dst.bak"
    end
    if test $mode = copy
        cp $src $dst
    else
        ln -s $src $dst
    end
    and echo "Installiert: $dst"
end

for f in $code
    __shortcuts_put $repo/$f $conf/$f $mode
end

# Liste: beim Kopieren eine vorhandene eigene Liste nicht überschreiben
if test $mode = copy; and test -f $conf/$list; and not test -L $conf/$list
    echo "Behalten: $conf/$list (vorhandene Liste)"
else
    __shortcuts_put $repo/$list $conf/$list $mode
end

for dep in fzf column
    if not command -q $dep
        echo "Hinweis: '$dep' fehlt noch, siehe README (Voraussetzungen)." >&2
    end
end

echo
echo "Fertig. Neue Shell öffnen oder 'exec fish', dann: shortcuts (oder keys, oder F1)"
