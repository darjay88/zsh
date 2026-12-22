# claude: sync the bot-one-v2 Claude memory folder (a git repo) around each session,
# so the laptop and the home PC share one memory. Skips the sync if the folder is not a repo.
unalias claude 2>/dev/null
function claude {
  local m="$HOME/.claude/projects/$(echo "$HOME/bot-one-v2" | tr '/' '-')/memory"
  if ! git -C "$m" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
    command claude "$@"; return
  fi
  git -C "$m" pull -q --rebase --autostash
  command claude "$@"
  local rc=$?
  git -C "$m" add -A
  git -C "$m" diff --cached --quiet || git -C "$m" commit -qm "memory from $(hostname)"
  git -C "$m" pull -q --rebase && git -C "$m" push -q
  return $rc
}
