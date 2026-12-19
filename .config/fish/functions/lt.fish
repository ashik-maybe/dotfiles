# lt — Show the directory tree, colored, respecting .gitignore.
# FORCES: colors, type marks, dirs first, gitignore, empty dirs pruned,
#         junk excluded even outside a git repo.
#   lt                        # repo map; ignored files stay out
#   lt -L 2                   # two levels deep
#   lt -a                     # include dotfiles
#   lt src/                   # one subtree
# See also: ez -T.
function lt --description "Display directory tree structure recursively"
    if command -q tree
        command tree -C -F --dirsfirst --gitignore --prune \
            -I .git -I node_modules -I dist -I build -I __pycache__ \
            -I .venv -I target -I vendor -I .cache $argv
    else if command -q eza
        command eza --tree --group-directories-first --git-ignore --icons=auto \
            --ignore-glob='.git|node_modules|dist|build|__pycache__|.venv|target|vendor|.cache' \
            $argv
    else
        echo "lt: install tree or eza" >&2
        return 127
    end
end
