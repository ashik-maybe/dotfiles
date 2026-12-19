# l — List files with size and long-ISO date. Directories first.
#   l                         # who is here, how big, when touched
#   l -a                      # include dotfiles
#   l -t                      # newest first (your sort wins over the default)
#   l src/                    # list one directory
# See also: ll, la, ez.
function l --description "List directory contents with sizes and long-ISO dates"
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
        command eza -l --group-directories-first --classify=auto --icons=auto --time-style=long-iso $args
    else
        command ls -lh --time-style=long-iso --group-directories-first -p $argv
    end
end
