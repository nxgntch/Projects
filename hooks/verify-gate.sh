#!/bin/bash
# verification-before-completion: PreToolUse hook on Bash and on a pull request tool call. In a session that never loaded
# verification-before-completion, the first git commit, git push or pull request is denied with one line naming the skill;
# a second one goes through. Codex reads the same hooks.json but has no Skill tool, so there it asks once per session
# whatever was loaded. A commit or push that skips the git hooks (--no-verify, commit's -n, -c core.hooksPath) is denied
# every time, loaded or not. Always exits 0.
. "$(dirname "$0")/json.sh"
INPUT=''; [ -t 0 ] || INPUT="$(cat)"
pass() { echo '{}'; exit 0; }

re='"tool_name"[[:space:]]*:[[:space:]]*"Bash"'
if [[ $INPUT =~ $re ]]; then
  re='"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'; [[ $INPUT =~ $re ]] || pass
  # The command as the shell reads it: decoded, so a commit on a later line counts, and with heredoc bodies (data) dropped.
  CMD=$(printf '%s\n' "$(unescape_json "${BASH_REMATCH[1]}")" | awk '
    w != "" { t = $0; if (tabs) sub(/^\t+/, "", t); if (t == w) w = ""; next }
    { print }
    match($0, /(^|[^<])<<-?[ \t]*["\047\\]?[A-Za-z_][A-Za-z0-9_]*/) {
      w = substr($0, RSTART, RLENGTH); tabs = w ~ /<<-/; sub(/^.*<<-?[ \t]*["\047\\]?/, "", w) }')
  re='(^|[^[:alnum:]_.-])(git([[:space:]]+[^[:space:];&|]+)*[[:space:]]+(commit|push)|gh[[:space:]]+pr[[:space:]]+create)([^[:alnum:]_-]|$)'
  [[ $CMD =~ $re ]] || pass
  # Skipping the git hooks is refused every time. Quoted text is a message, not a flag, so it is dropped first; `sub`
  # reaches git's subcommand past its own options, so `git log --grep commit -n 5` is no commit.
  # shortcut: include.path, includeIf.*.path, GIT_CONFIG_* variables, a quoted flag ('--no-verify', -c "core.hooksPath=…"),
  # an abbreviated --no-verify (--no-verif), a commit after a `<<WORD` inside quoted text, and a commit inside a heredoc fed
  # to a shell (`bash <<EOF`) go unchecked; add them if one is ever used.
  # Quotes go across lines (a message spans them); then a continued line joins, and a newline ends a command like `;`.
  Q=$CMD; qre="'[^']*'|\"([^\"\\\\]|\\\\.)*\""
  while [[ $Q =~ $qre ]]; do Q=${Q/"${BASH_REMATCH[0]}"/}; done
  Q=${Q//$'\\\n'/ }; Q=${Q//$'\n'/;}
  opt='([[:space:]]+(-[Cc][[:space:]]+[^[:space:];&|]+|-[^[:space:];&|]+))*'   # git's own options, before its subcommand
  sub="git${opt}[[:space:]]+"
  nv="${sub}(commit|push)([[:space:]]+[^;&|]*)?[[:space:]]--no-verify([[:space:];&|)]|$)"
  n="${sub}commit([[:space:]]+[^;&|]*)?[[:space:]]-[^-[:space:]mFCctSu]*n"
  hp="git${opt}[[:space:]]+-c[[:space:]]*core\.hookspath[^[:space:];&|]*${opt}[[:space:]]+(commit|push)"   # on this commit or push only
  shopt -s nocasematch; [[ $Q =~ $hp ]] && hpx=1; shopt -u nocasematch
  if [[ $Q =~ $nv || $Q =~ $n || -n ${hpx-} ]]; then
    deny_tool "[verification-before-completion] This command skips the repo's git hooks (--no-verify, -n or -c core.hooksPath), the checks every commit and push must pass: run it without that and fix what the hooks report. If the owner wants the hooks skipped, they run the command themselves. Nothing in this command ran."
    exit 0
  fi
fi
gate_asked pwf-verify-gate || skill_gate_open verification-before-completion && pass
ASKED="${XDG_CACHE_HOME:-${HOME:-/tmp}/.cache}/pwf-verify-gate/$SID"
{ mkdir -p "${ASKED%/*}" && : > "$ASKED"; } 2>/dev/null
deny_tool "[verification-before-completion] A commit, push or pull request says the work is in a state: load projects:verification-before-completion first and run its gate (the full check, fresh, its output read). Committing work in progress on request, or already verified another way: say so and run it again. Nothing in this command ran: re-send all of it, not only the part that commits. Asked once per session."
exit 0
