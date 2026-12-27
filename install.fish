#!/usr/bin/env fish
# Installs shortcuts into your fish configuration.
#   ./install.fish              symlink to this repo (update with git pull)
#   ./install.fish --copy       copy the files (repo no longer needed afterwards)
#   ./install.fish --uninstall  remove it again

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
        echo "Usage: ./install.fish [--copy | --uninstall]" >&2
        exit 1
end

set -l code functions/shortcuts.fish functions/keys.fish conf.d/shortcuts.fish
set -l list shortcuts.txt

if test $mode = uninstall
    for f in $code
        if test -L $conf/$f; or test -f $conf/$f
            rm $conf/$f; and echo "Removed: $conf/$f"
        end
    end
    # Only remove the list if it is a link into the repo; keep personal copies
    if test -L $conf/$list
        rm $conf/$list; and echo "Removed: $conf/$list"
    else if test -f $conf/$list
        echo "Kept: $conf/$list (your own copy, delete it yourself if you like)"
    end
    functions -e shortcuts keys __shortcuts_bind_f1 2>/dev/null
    exit 0
end

mkdir -p $conf/functions $conf/conf.d

function __shortcuts_put --argument-names src dst mode
    if test -L $dst
        rm $dst
    else if test -e $dst
        mv $dst $dst.bak; and echo "Backed up: $dst -> $dst.bak"
    end
    if test $mode = copy
        cp $src $dst
    else
        ln -s $src $dst
    end
    and echo "Installed: $dst"
end

for f in $code
    __shortcuts_put $repo/$f $conf/$f $mode
end

# List: when copying, never overwrite an existing personal list
if test $mode = copy; and test -f $conf/$list; and not test -L $conf/$list
    echo "Kept: $conf/$list (existing list)"
else
    __shortcuts_put $repo/$list $conf/$list $mode
end

for dep in fzf column
    if not command -q $dep
        echo "Note: '$dep' is missing, see README (Requirements)." >&2
    end
end

echo
echo "Done. Open a new shell or run 'exec fish', then: shortcuts (or keys, or F1)"
