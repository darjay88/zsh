# Uses:
#   Plugins:      zsh-vi-mode, zsh-autosuggestions,
#                 fast-syntax-highlighting, zsh-history-substring-search
#   Prompt:       starship
#   Navigation:   zoxide, fzf, fd
#   CLI tools:    eza, bat, nvim, ripgrep
#   Node:         nvm
fastfetch

# GPG needs the current terminal for pinentry (interactive shells only)
export GPG_TTY=$TTY

# =========================================================
# History
# =========================================================

# zsh won't create missing parent directories for these files
mkdir -p "$XDG_STATE_HOME/zsh" "$XDG_CACHE_HOME/zsh"

HISTFILE="$XDG_STATE_HOME/zsh/history"
HISTSIZE=100000
SAVEHIST=100000

setopt APPEND_HISTORY
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS
setopt HIST_IGNORE_SPACE
setopt HIST_EXPIRE_DUPS_FIRST
setopt HIST_FIND_NO_DUPS

# =========================================================
# Shell behaviour
# =========================================================

setopt AUTOCD
setopt NOBEEP
setopt NUMERIC_GLOB_SORT  # sort file10 after file9, not after file1
setopt INTERACTIVE_COMMENTS  # allow "# comments" in pasted commands

# =========================================================
# Completion
# =========================================================

# Load completion system
autoload -Uz compinit

# Initialize completion with cached metadata file
compinit -d "$XDG_CACHE_HOME/zsh/zcompdump"

# Enable interactive completion menu selection
zstyle ':completion:*' menu select

# Make completion case-insensitive
# Example: "doc" can complete to "Documents"
zstyle ':completion:*' matcher-list 'm:{a-z}={A-Za-z}'  # lowercase input matches upper and lower

# =========================================================
# Modular Config Files
# =========================================================

# fzf configuration (fzf's own key bindings are loaded from
# zvm_after_init in bindings.zsh so zsh-vi-mode doesn't wipe them)
source "$ZDOTDIR/fzf.zsh"

# Aliases
source "$ZDOTDIR/aliases.zsh"

# Claude wrapper: shares the Claude memory repo between machines
source "$ZDOTDIR/claude.zsh"

# Custom keybindings (must come before plugins.zsh)
source "$ZDOTDIR/bindings.zsh"

# Plugins and plugin manager
source "$ZDOTDIR/plugins.zsh"

# Prompt/theme
source "$ZDOTDIR/prompt.zsh"

# =========================================================
# Node / NVM
# =========================================================

export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && source "$NVM_DIR/bash_completion"

# =========================================================
# Morning Trading Bot Reminder
# =========================================================

# Anonymous function keeps hour/day out of your shell's variables
() {
  local hour=$(date +%H) day=$(date +%u)
  if (( day <= 5 && 10#$hour < 10 )); then
    print -P "\n%B%F{yellow}[!] TRADING REMINDER:%f%b Remember to run your scanner before market open!"
    print -P "    %F{green}python /home/jay/multi_dte_iron_condor/ma_strategy_spy.py%f\n"
  fi
}

# =========================================================
# Smart directory navigation
# =========================================================

# zoxide must be initialized last (after compinit and anything
# that touches the chpwd/precmd hooks)
eval "$(zoxide init zsh)"

# daily-run reminder 09:15-10:15 ET (bot-one-live)
[[ -r ~/bot-one-live/scan_reminder.sh ]] && source ~/bot-one-live/scan_reminder.sh
[ -x ~/.local/bin/mise ] && eval "$(~/.local/bin/mise activate zsh)"
