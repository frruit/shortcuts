function shortcuts --description 'Tastenkürzel-Spickzettel (z.B. shortcuts, shortcuts screen, shortcuts -e)'
    # Liste: $SHORTCUTS_FILE, sonst ~/.config/fish/shortcuts.txt
    set -l file ~/.config/fish/shortcuts.txt
    if set -q SHORTCUTS_FILE
        set file $SHORTCUTS_FILE
    end

    switch "$argv[1]"
        case -h --help
            echo 'Aufruf: shortcuts [SUCHBEGRIFF]   Spickzettel anzeigen, optional vorgefiltert'
            echo '        shortcuts -e | --edit     Liste im Editor öffnen'
            echo "Liste:  $file"
            return 0
        case -e --edit
            set -l editor $VISUAL $EDITOR nano vi
            eval $editor[1] (string escape -- $file)
            return
    end

    if not test -r $file
        echo "shortcuts: Liste nicht gefunden: $file" >&2
        return 1
    end
    if not command -q fzf
        echo 'shortcuts: fzf ist nicht installiert' >&2
        return 1
    end

    # Kommentare und Leerzeilen weg, Spalten am Tab ausrichten, in fzf anzeigen
    string match -v -r '^\s*(#|$)' <$file \
        | column -t -s \t \
        | fzf --query="$argv" --no-sort --layout=reverse --height=80% \
            --header="Tippen zum Filtern · Esc/Enter schließt · Datei: $file" \
            --prompt='Tastenkürzel> ' >/dev/null
    return 0
end
