# fzf — defaults for fzf key bindings and fuzzy completion.
# Loaded before config.fish; config.fish sources `fzf --fish` for interactive shells.
# Prefers mise-managed tools; falls back to local tools.

if command -q fd
    set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --exclude .git'
else if command -q fdfind
    set -gx FZF_DEFAULT_COMMAND 'fdfind --type f --hidden --exclude .git'
end

set -gx FZF_DEFAULT_OPTS '--height=60% --layout=reverse --border=rounded --info=inline --prompt="❯ "'

set -l file_preview 'sed -n "1,200p" -- {}'
if command -q bat
    set file_preview 'bat --color=always --style=numbers --line-range=:200 -- {}'
end

set -l dir_preview 'ls -la -- {}'
if command -q eza
    set dir_preview 'eza --tree --icons=auto --level=2 --color=always -- {} 2>/dev/null'
end

set -gx FZF_CTRL_T_OPTS "--preview 'if test -d {}; $dir_preview; else; $file_preview; end' --preview-window=right,55%,border-left"
set -gx FZF_ALT_C_OPTS "--preview '$dir_preview' --preview-window=right,55%,border-left"
