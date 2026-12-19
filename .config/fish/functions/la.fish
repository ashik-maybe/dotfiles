# la — List names only. Dotfiles included, directories first.
#   la                        # what is hidden here
#   la -l                     # add details; your flags append to the defaults
#   la src/                   # list one directory
# See also: l, ll, ez.
function la --description "List all files including hidden entries, directories first"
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
        command eza -a --group-directories-first --classify=auto --icons=auto $args
    else
        command ls -A --group-directories-first -p $argv
    end
end
