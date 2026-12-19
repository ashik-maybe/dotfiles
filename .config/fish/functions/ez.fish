# ez — List files with eza: long view, git status, directories first.
#   ez                        # files plus git state
#   ez -T                     # tree view
#   ez -T --level 2           # tree, two levels deep
#   ez -la                    # include dotfiles
#   eza                       # raw binary: names-only grid, no forced flags
# See also: l, ll, la, lt.
function ez --description "Long listing with git status via eza"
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
        command eza -l --git --group-directories-first --icons=auto $args
    else
        command ls -lh --time-style=long-iso --group-directories-first -p $args
    end
end
