# ---------------------------------------------------------------------------
# Environment
# ---------------------------------------------------------------------------
set -gx EDITOR vim
set -gx CLICOLOR 1

# no "Welcome to fish" banner
set -g fish_greeting

# nix - the installer hooks
if not type -q nix
    if test -e /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish
        source /nix/var/nix/profiles/default/etc/profile.d/nix-daemon.fish
    else if test -e $HOME/.nix-profile/etc/profile.d/nix.fish
        source $HOME/.nix-profile/etc/profile.d/nix.fish
    end
end

# homebrew (last, so it ends up first on PATH)
if test -x /opt/homebrew/bin/brew
    /opt/homebrew/bin/brew shellenv fish | source
end

# ---------------------------------------------------------------------------
# Interactive shells only
# ---------------------------------------------------------------------------
if status is-interactive
    # aliases
    alias bb 'brew update && brew upgrade && brew cleanup && brew doctor'
    alias gg 'git log --graph --oneline --decorate'
    
    # fzf key bindings
    if type -q fzf
        fzf --fish | source
    end

    # direnv (keep last so its hook runs after everything else)
    if type -q direnv
        direnv hook fish | source
    end
end

