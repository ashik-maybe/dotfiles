# c — Clear the screen, or change directory when given a path.
#   c                         # clear the screen
#   c ~/Documents             # change to the path
#   c ..                      # any cd target works
#   c -                       # previous directory
function c --description "Quickly clear terminal screen or change directory"
    if set -q argv[1]
        if test "$argv[1]" = "-"
            cd -
        else
            cd -- $argv
        end
    else
        clear
    end
end
