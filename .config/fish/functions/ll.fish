# ll — Full listing: permissions, owner, size, date. Dotfiles included.
#   ll                        # who owns what, what is executable
#   ll -t                     # newest first
#   ll src/                   # list one directory
# See also: l, la, ez.
function ll --description "List directory contents with extended file permissions and size"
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
        command eza -la --group-directories-first --classify=auto --icons=auto --time-style=long-iso $args
    else
        command ls -lAh --time-style=long-iso --group-directories-first -p $argv
    end
end
