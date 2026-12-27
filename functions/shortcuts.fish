function shortcuts --description 'Keyboard shortcut cheat sheet (e.g. shortcuts, shortcuts screen, shortcuts -e)'
    # List file: $SHORTCUTS_FILE, otherwise ~/.config/fish/shortcuts.txt
    set -l file ~/.config/fish/shortcuts.txt
    if set -q SHORTCUTS_FILE
        set file $SHORTCUTS_FILE
    end

    switch "$argv[1]"
        case -h --help
            echo 'Usage: shortcuts [QUERY]       show the cheat sheet, optionally pre-filtered'
            echo '       shortcuts -e | --edit   open the list in your editor'
            echo "List:  $file"
            return 0
        case -e --edit
            set -l editor $VISUAL $EDITOR nano vi
            eval $editor[1] (string escape -- $file)
            return
    end

    if not test -r $file
        echo "shortcuts: list not found: $file" >&2
        return 1
    end
    if not command -q fzf
        echo 'shortcuts: fzf is not installed' >&2
        return 1
    end

    # Drop comments and blank lines, align columns on tabs, show in fzf
    string match -v -r '^\s*(#|$)' <$file \
        | column -t -s \t \
        | fzf --query="$argv" --no-sort --layout=reverse --height=80% \
            --header="Type to filter · Esc/Enter closes · File: $file" \
            --prompt='Shortcuts> ' >/dev/null
    return 0
end
