# lt — Show the directory tree, colored, respecting .gitignore.
# Prefers eza (mise-managed); falls back to local tree.
#   lt                        # repo map; ignored files stay out
#   lt -L 2                   # two levels deep
#   lt -a                     # include dotfiles
#   lt src/                   # one subtree
# See also: ez -T.
function lt --description "Display directory tree structure recursively"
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
        command eza --tree --group-directories-first --git-ignore --icons=auto \
            --ignore-glob='.git|node_modules|dist|build|__pycache__|.venv|target|vendor|.cache' \
            $args
    else if command -q tree
        command tree -C -F --dirsfirst --gitignore --prune \
            -I .git -I node_modules -I dist -I build -I __pycache__ \
            -I .venv -I target -I vendor -I .cache $args
    else
        echo "lt: install eza or tree" >&2
        return 127
    end
end
