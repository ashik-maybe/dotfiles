# ff — Find files by name pattern. Case-insensitive, files only.
#   ff '*.md'                 # every markdown file below here
#   ff 'docker*'              # names starting with docker
#   ff '*lock*'               # package-lock, Cargo.lock, yarn.lock
# See also: fn (files and directories), fd.
function ff --description "Find files by name pattern (case-insensitive)"
    if test (count $argv) -ne 1
        echo "usage: ff <pattern>" >&2
        return 2
    end
    command find . -type f -iname "$argv[1]"
end
