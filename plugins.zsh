# =========================================================
# Plugins
# =========================================================

ZPLUGINDIR="${ZDOTDIR:-$HOME/.config/zsh}/plugins"

_zplugin_load() {
  local plugin_path="${ZPLUGINDIR}/${2}"
  if [[ ! -d "$plugin_path" ]]; then
    mkdir -p "$ZPLUGINDIR"
    echo "Installing ${2}..."
    git clone --depth=1 "https://github.com/${1}/${2}" "$plugin_path" \
      || { echo "ERROR: failed to install ${2}" >&2; return 1; }
  fi
  source "${plugin_path}/${2}.plugin.zsh"
}

zplugin-update() {
  local dir
  for dir in "${ZPLUGINDIR}"/*/; do
    echo "Updating ${dir:t}..."
    git -C "$dir" pull --ff-only
  done
}

# Load order matters: every plugin below wraps ZLE widgets.
#
# 1. zsh-vi-mode first, initialized immediately. By default it defers its
#    init to the first prompt and then overrides reset-prompt (and resets
#    all keybindings) underneath the wrappers the other plugins already
#    installed -> recursive wrappers -> "maximum nested function level".
ZVM_INIT_MODE=sourcing
_zplugin_load jeffreytse zsh-vi-mode

# 2. Autosuggestions. reset-prompt only redraws, so don't wrap it.
ZSH_AUTOSUGGEST_IGNORE_WIDGETS+=(reset-prompt)
_zplugin_load zsh-users zsh-autosuggestions

# 3. Syntax highlighting, then history-substring-search, which its README
#    says must be loaded after the syntax highlighter.
_zplugin_load zdharma-continuum fast-syntax-highlighting
_zplugin_load zsh-users zsh-history-substring-search

# Up/Down -> history search by substring (^[[A/^[[B are the arrow escape codes).
# Bound here, after the plugin defines the widgets; zsh-vi-mode has already
# initialized at this point, so it won't reset these.
bindkey '^[[A' history-substring-search-up
bindkey '^[[B' history-substring-search-down
