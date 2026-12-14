# =========================================================
# Keybindings
# =========================================================
#
# This file is sourced BEFORE plugins.zsh. zsh-vi-mode calls the two
# functions below while it loads, so they must be defined first.

# zsh-vi-mode settings. These go in zvm_config because $ZVM_CURSOR_*
# only exist once the plugin has been sourced; set at top level they
# expand to empty strings.
zvm_config() {
  # Cursor shape per vi mode
  ZVM_INSERT_MODE_CURSOR=$ZVM_CURSOR_BEAM
  ZVM_NORMAL_MODE_CURSOR=$ZVM_CURSOR_BLOCK
  ZVM_VISUAL_MODE_CURSOR=$ZVM_CURSOR_BLOCK

  # Disable command mode line highlight
  ZVM_VI_HIGHLIGHT_BACKGROUND=none
  ZVM_VI_HIGHLIGHT_FOREGROUND=none
  ZVM_VI_HIGHLIGHT_EXTRASTYLE=none
}

# zsh-vi-mode resets all bindings on init, so custom bindings
# must be registered via this hook to survive.
zvm_after_init() {
  # fzf: Ctrl+T (files), Ctrl+R (history), Alt+C (cd), ** + Tab completion.
  # Sourced here, not in .zshrc, or zsh-vi-mode would wipe the bindings.
  if command -v fzf >/dev/null; then
    source <(fzf --zsh)
  fi

  # Ctrl+Right -> move forward one word (^[[1;5C is the terminal escape code)
  bindkey '^[[1;5C' forward-word

  # Ctrl+Left -> move backward one word (^[[1;5D is the terminal escape code)
  bindkey '^[[1;5D' backward-word

  # Ctrl+F -> fzf file picker (no hidden files)
  bindkey '^F' _fzf_file_no_hidden

  # Ctrl+\ -> toggle autosuggestions (useful for screen recordings)
  bindkey '^\' autosuggest-toggle

  # Up/Down (history-substring-search) are bound at the end of plugins.zsh:
  # binding a widget before its plugin defines it makes
  # fast-syntax-highlighting print "unhandled ZLE widget".
}
