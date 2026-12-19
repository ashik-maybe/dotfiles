# fzf — defaults for fzf key bindings and fuzzy completion.
# Loaded before config.fish; config.fish sources `fzf --fish` for interactive shells.

if command -q fd
    set -gx FZF_DEFAULT_COMMAND 'fd --type f --hidden --exclude .git'
else if command -q fdfind
    set -gx FZF_DEFAULT_COMMAND 'fdfind --type f --hidden --exclude .git'
end

set -gx FZF_DEFAULT_OPTS '--height=60% --layout=reverse --border=rounded --info=inline --prompt="❯ "'

if command -q bat
    set -gx FZF_CTRL_T_OPTS "--preview 'if test -d {}; eza --tree --icons=auto --level=2 --color=always -- {} 2>/dev/null; else; bat --color=always --style=numbers --line-range=:200 -- {}; end' --preview-window=right,55%,border-left"
else
    set -gx FZF_CTRL_T_OPTS "--preview 'if test -d {}; ls -la -- {}; else; sed -n \"1,200p\" -- {}; end' --preview-window=right,55%,border-left"
end

if command -q eza
    set -gx FZF_ALT_C_OPTS "--preview 'eza --tree --icons=auto --level=2 --color=always -- {} 2>/dev/null' --preview-window=right,55%,border-left"
end
