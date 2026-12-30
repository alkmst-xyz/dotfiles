if status is-interactive
    # Commands to run in interactive sessions can go here
end

# add user specific path
fish_add_path $HOME/.local/bin/

# tabtab source for packages
# uninstall by removing these lines
[ -f ~/.config/tabtab/fish/__tabtab.fish ]; and . ~/.config/tabtab/fish/__tabtab.fish; or true

# disable greeting
set -g fish_greeting

# abbreviations
abbr -a -- vim nvim
abbr -a -- ll ls -la

# set nvim as default editor
set -gx EDITOR nvim

# ==============================================================================

# pyenv
set -Ux PYENV_ROOT $HOME/.pyenv
fish_add_path $PYENV_ROOT/bin
pyenv init - | source

# golang
fish_add_path $HOME/.local/go/bin
fish_add_path $HOME/go/bin

# turso
source $HOME/.turso/env.fish

# zig
fish_add_path $HOME/.local/zig

# ==============================================================================

# NOTE: Place at the end.
# starship
starship init fish | source

# ==============================================================================
# end
