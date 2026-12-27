# F1 öffnet den Tastenkürzel-Spickzettel (normaler Modus und vi-Insert-Modus).
status is-interactive; or return

function __shortcuts_bind_f1 --on-variable fish_key_bindings
    # fish 4 kennt Tastennamen direkt, fish 3 braucht dafür -k
    set -l key f1
    if string match -qr '^[0-3]\.' $version
        set key -k f1
    end
    bind $key 'shortcuts; commandline -f repaint'
    bind -M insert $key 'shortcuts; commandline -f repaint'
end

__shortcuts_bind_f1
