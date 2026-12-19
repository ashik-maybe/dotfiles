# ls — List directory contents.
# Prefers eza (mise-managed); falls back to local ls.
#   ls                        # list current directory
#   ls -la                    # long view with dotfiles
#   ls src/                   # list a path
function ls --description "List directory contents (eza preferred, ls fallback)"
    set -l args $argv
    set -l has_path false
    for a in $argv
        if test "$a" = "--"
            set has_path true
            break
        end
        if not string match -qr '^-' -- $a; and test -e "$a"
            set has_path true
            break
        end
    end
    if not $has_path
        set -a args .
    end

    if command -q eza
        command eza --group-directories-first --classify=auto --icons=auto $args
    else
        command ls --color=auto $argv
    end
end
