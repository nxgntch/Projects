# Sourced by the task-observer scripts and hooks, never run (like hooks/json.sh). bash 3.2-compatible.
# observe_root          sets root (moved by a redirect file in it), root_set (the root before that), OBS_DIR, LOG_DIR;
#                       returns 1, printing nothing, unless root is absolute (a relative root follows no redirect)
#                       (a Windows drive path counts: Git Bash's find, awk and dirname take it as given)
# observe_root_or_exit  the same, but prints the refusal to stderr and exits 2
# STATUS_AWK            awk source defining fm_status(line): a `status:` line's value, without the key,
#                       surrounding quotes, a trailing CR or a # comment
# SECRET_RE             ERE matching a real credential shape, not inside a word (AWS, GitHub, GitLab, OpenAI/Anthropic, Stripe, npm, Slack, Google, PEM)
# in_clone <clone> <dir>  0 when <clone>/.git exists and both paths are in one git work tree
observe_root() {
  root="${PWF_OBSERVE_ROOT:-$HOME/.projects}"; root_set=$root
  # The redirect's first line is the log the agent chose: hooks never see a variable the agent exports, but read this.
  case $root in (/*|[A-Za-z]:[/\\]*) [ ! -s "$root/redirect" ] || root=$(head -n 1 "$root/redirect" | tr -d '\r') ;; esac
  OBS_DIR="$root/skill-observations"
  LOG_DIR="$OBS_DIR/observation-log"
  case $root in (/*|[A-Za-z]:[/\\]*) return 0 ;; esac
  return 1
}
observe_root_or_exit() {
  observe_root || { echo "PWF_OBSERVE_ROOT must be an ABSOLUTE path, never relative to the cwd: got '$root'" >&2; exit 2; }
}
SECRET_RE='(^|[^A-Za-z0-9_-])((AKIA|ASIA)[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9]{36}|github_pat_[A-Za-z0-9_]{22,}|glpat-[A-Za-z0-9_-]{20,}|sk-(ant-)?[A-Za-z0-9_-]{20,}|sk_live_[A-Za-z0-9]{24,}|npm_[A-Za-z0-9]{36}|xox[baprs]-[A-Za-z0-9-]{10,}|-----BEGIN [A-Z ]*PRIVATE KEY|AIza[0-9A-Za-z_-]{35})'
STATUS_AWK='function fm_status(l) {
  sub(/^status:[ \t]*/, "", l); sub(/\r$/, "", l); sub(/[ \t]+#.*$/, "", l); sub(/[ \t]+$/, "", l)
  sub(/^["\047]/, "", l); sub(/["\047]$/, "", l); return l
}
'
in_clone() {
  local top
  [ -d "$1/.git" ] || return 1
  top=$(git -C "$1" rev-parse --show-toplevel 2>/dev/null)
  [ -n "$top" ] && [ "$(git -C "$2" rev-parse --show-toplevel 2>/dev/null)" = "$top" ]
}
