#!/bin/bash
# verification-before-completion: PreToolUse hook on Bash, on a pull request tool call and on a GitHub file tool
# (push_files, create_or_update_file, delete_file). In a session that never loaded verification-before-completion, the
# first git commit, git push, pull request or file-tool write is denied with one line naming the skill; a second one goes
# through. Codex reads the same hooks.json but has no Skill tool, so there it asks once per session whatever was loaded.
# Denied every time, loaded or not: a commit or push that skips the git hooks (--no-verify, commit's -n,
# -c core.hooksPath), a git config that unsets core.hooksPath or points it at /dev/null, and a file-tool write to the
# repo of a checkout that has a hooks path (the API runs no git hook). Always exits 0.
. "$(dirname "$0")/json.sh"
INPUT=''; [ -t 0 ] || INPUT="$(cat)"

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
  COMMIT=; [[ $CMD =~ $re ]] && COMMIT=1
  # Nothing to check below without a commit, push or hooks-path setting: pass before the quote-stripping, which is slow on a long command.
  shopt -s nocasematch; [[ -n $COMMIT || $CMD == *core.hookspath* ]] || pass; shopt -u nocasematch
  # Skipping the git hooks is refused every time. Quoted text is a message, not a flag, so it is dropped first; `sub`
  # reaches git's subcommand past its own options, so `git log --grep commit -n 5` is no commit.
  # shortcut: include.path, includeIf.*.path, GIT_CONFIG_* variables, a quoted flag or value ('--no-verify', -c "core.hooksPath=…", "/dev/null"),
  # an abbreviated --no-verify (--no-verif), a commit after a `<<WORD` inside quoted text, a commit inside a heredoc fed
  # to a shell (`bash <<EOF`), and a hooks path set to any other folder with no hooks in it go unchecked; add them if one is ever used.
  # Quotes go across lines (a message spans them); then a continued line joins, and a newline ends a command like `;`.
  Q=$CMD; qre="'[^']*'|\"([^\"\\\\]|\\\\.)*\""
  while [[ $Q =~ $qre ]]; do Q=${Q/"${BASH_REMATCH[0]}"/}; done
  Q=${Q//$'\\\n'/ }; Q=${Q//$'\n'/;}
  opt='([[:space:]]+(-[Cc][[:space:]]+[^[:space:];&|]+|-[^[:space:];&|]+))*'   # git's own options, before its subcommand
  sub="git${opt}[[:space:]]+"
  nv="${sub}(commit|push)([[:space:]]+[^;&|]*)?[[:space:]]--no-verify([[:space:];&|)]|$)"
  n="${sub}commit([[:space:]]+[^;&|]*)?[[:space:]]-[^-[:space:]mFCctSu]*n"
  hp="git${opt}[[:space:]]+-c[[:space:]]*core\.hookspath[^[:space:];&|]*${opt}[[:space:]]+(commit|push)([^[:alnum:]_-]|$)"   # on this commit or push only, not commit-tree or commit-graph
  # The hooks turned off for every later commit: the path unset, or pointed at /dev/null. Setting it (the setup command) is not one.
  cfg="git${opt}[[:space:]]+config([[:space:]]+[^;&|]*)?[[:space:]]((--unset(-all)?|unset)([[:space:]]+-[^[:space:];&|]+)*[[:space:]]+core\.hookspath|core\.hookspath[[:space:]]+/dev/null)([[:space:];&|)]|$)"
  shopt -s nocasematch; [[ $Q =~ $hp || $Q =~ $cfg ]] && hpx=1; shopt -u nocasematch
  if [[ -n ${hpx-} ]] || [[ -n $COMMIT && ( $Q =~ $nv || $Q =~ $n ) ]]; then
    deny_tool "[verification-before-completion] This command skips the repo's git hooks (--no-verify, -n, -c core.hooksPath or git config core.hooksPath), the checks every commit and push must pass: run it without that and fix what the hooks report. If the owner wants the hooks skipped, they run the command themselves. Nothing in this command ran."
    exit 0
  fi
  [ -n "$COMMIT" ] || pass
fi
# A GitHub file tool commits through the API, where no git hook runs: refused every time when it writes to the repo this
# checkout pushes to and the checkout has a hooks path; any other write is asked once, like a commit.
# shortcut: a session opened outside the checkout is only asked once, as for a commit; look one folder down if that is ever needed.
re='"tool_name"[[:space:]]*:[[:space:]]*"mcp__[^"]*(push_files|create_or_update_file|delete_file)"'
if [[ $INPUT =~ $re ]]; then
  dir=${CLAUDE_PROJECT_DIR:-.}; slug=
  for k in owner repo; do re="\"$k\"[[:space:]]*:[[:space:]]*\"([^\"]*)\""; [[ $INPUT =~ $re ]] && slug="${slug:+$slug/}${BASH_REMATCH[1]}"; done
  url=$(git -C "$dir" config --get remote.origin.url 2>/dev/null); url=${url%/}; url=${url%.git}
  shopt -s nocasematch
  if git -C "$dir" config core.hooksPath >/dev/null 2>&1 && [[ $slug == */* && $url == *[/:]"$slug" ]]; then
    deny_tool "[verification-before-completion] This tool commits to $slug through the API, so this checkout's git hooks never run on the change: make it in the checkout and commit and push it with git. If the owner wants the hooks skipped, they make the change themselves. Nothing was written."
    exit 0
  fi
  shopt -u nocasematch
fi
gate_asked pwf-verify-gate || skill_gate_open verification-before-completion && pass
gate_deny pwf-verify-gate "[verification-before-completion] A commit, push or pull request says the work is in a state: load projects:verification-before-completion first and run its gate (the full check, fresh, its output read). Committing work in progress on request, or already verified another way: say so and run it again. Nothing in this command ran: re-send all of it, not only the part that commits. Asked once per session."
exit 0
