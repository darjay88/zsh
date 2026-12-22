
# ---------- XDG base directories ----------
# Centralizes config/cache/data locations
export XDG_CONFIG_HOME="$HOME/.config"
export XDG_CACHE_HOME="$HOME/.cache"
export XDG_DATA_HOME="$HOME/.local/share"
export XDG_STATE_HOME="$HOME/.local/state"

# ---------- Editor ----------
# Default editor used by git, crontab, etc.
export EDITOR="nvim"
export VISUAL="nvim"

# ---------- Pager ----------
if command -v bat >/dev/null 2>&1; then
  export MANPAGER="bat -l man -p"
elif command -v batcat >/dev/null 2>&1; then
  export MANPAGER="batcat -l man -p"
fi

# ---------- Starship ----------
export STARSHIP_CONFIG="$ZDOTDIR/starship.toml"

# ---------- PATH ----------
# Personal binaries/scripts. typeset -U drops duplicates, so nested
# shells don't keep prepending ~/.local/bin again.
typeset -U path PATH
path=("$HOME/.local/bin" $path)
export PATH

# GPG_TTY is set in .zshrc: .zshenv also runs for non-interactive
# shells, where $(tty) just returns "not a tty".
[ -f "$HOME/.cargo/env" ] && . "$HOME/.cargo/env"
