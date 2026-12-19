# fd — Find files by path pattern.
# FORCES: hidden files included, .git excluded. Pattern is regex, smart-case.
#   fd -e py                  # by extension
#   fd -g '*.py'              # glob syntax instead of regex
#   fd main.rs                # substring match anywhere in the path
#   fd --type d               # directories only
# See also: ff, fn.
function fd --description "Fast and user-friendly alternative to find"
    # Debian/Ubuntu ship the binary as fdfind, Fedora/mise as fd.
    if command -q fd
        command fd --hidden --exclude .git $argv
    else if command -q fdfind
        command fdfind --hidden --exclude .git $argv
    else
        echo "fd: command not found" >&2
        return 127
    end
end
