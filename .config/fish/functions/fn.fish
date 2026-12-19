# fn — Find files and directories by name pattern. Case-insensitive.
#   fn '*lock*'                # lock files and lock directories
#   fn '.venv*'                # locate virtualenvs fast
#   fn 'src'                   # files or directories named src
# See also: ff (files only), fd.
function fn --description "Find files and directories by name pattern (case-insensitive)"
    if test (count $argv) -ne 1
        echo "usage: fn <pattern>" >&2
        return 2
    end

    if command -q fd
        command fd --hidden --exclude .git --glob --ignore-case -- $argv[1] .
    else if command -q fdfind
        command fdfind --hidden --exclude .git --glob --ignore-case -- $argv[1] .
    else
        command find . -iname "$argv[1]"
    end
end
