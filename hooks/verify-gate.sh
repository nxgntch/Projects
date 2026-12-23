#!/bin/bash
# verification-before-completion: PreToolUse hook on Bash, on a pull request tool call and on a GitHub file tool
# (push_files, create_or_update_file, delete_file). In a session that never loaded verification-before-completion, the
# first git commit, git push, pull request, file-tool write or gh api commit is denied with one line naming the skill, and so is the
# rest of its parallel batch; the next one after the refusal reached the transcript goes through. Codex reads the same hooks.json but has no Skill tool, so there it asks once per session
# whatever was loaded. Denied every time, loaded or not: a commit or push that skips the git hooks as plainly written (--no-verify, commit's
# -n, -c core.hooksPath, HOME, XDG_CONFIG_HOME or XDG_CACHE_HOME set on the call, a dashed git-commit or git-push), a git config that unsets core.hooksPath or points it at /dev/null, a commit or push once the
# git hooks the session started with (or turned on since) are weaker (superpowers-session-start.sh records them), and an
# API commit (a file tool, or a gh api write to the contents or git endpoints or GraphQL's createCommitOnBranch, or
# another client naming those endpoints other than a plain curl read; a createCommitOnBranch with no repo in sight counts
# as the checkout's own) to a repo the checkout pushes to when the checkout has a hooks path (the API runs no git hook).
# This reads the command's text. On Claude Code hooks/git-wrapper/git checks each git call after bash has parsed it, so a
# quoted flag, a moved git dir or work tree, and hooks changed earlier in the same call are its job. Codex has no wrapper,
# and a git run past it (a full path, command -p, a changed PATH, PWF_SESSION_ID unset, the record deleted) or older than
# 2.31 is not checked by it: there a quoted flag goes unseen, and changed hooks until the next commit or push. A repo
# with no record (cloned after the session started, or outside its folder and the ones one down) has no hooks to compare:
# hooks changed there go unseen, unless the hooks path is plainly unset or pointed at /dev/null.
# Always exits 0.
. "$(dirname "$0")/json.sh"
export LC_ALL=C   # bytes, as bash splits words: in a UTF-8 locale its pattern replacement takes seconds on a long command
INPUT=''; [ -t 0 ] || INPUT="$(cat)"

# api_commit <owner/repo>: a write that commits through the GitHub API, where no git hook runs, is refused when it goes
# to a repo the checkout pushes to (any remote: a fork's upstream too) and the checkout has a hooks path. The checkout is
# the project folder's repo and each repo one folder down (a session started in a parent, or in a dotfiles home). gh fills {owner}/{repo} from
# the checkout, so a slug holding them is the checkout's own repo.
api_commit() {
  local slug=$1 dir r url own=
  dir=$(project_dir); dir=${dir:-.}
  case $slug in *'{owner}'*|*'{repo}'*) own=1 ;; esac
  set -- "$dir" "$dir"/*/.git; set -- "${@%/.git}"   # the project folder's repo, and every repo one folder down
  shopt -s nocasematch
  for r; do
    git -C "$r" config core.hooksPath >/dev/null 2>&1 || continue
    while read -r _ url _; do
      url=${url%/}; url=${url%.git}
      [[ -n $own || ( $slug == */* && $url == *[/:]"$slug" ) ]] || continue
      deny_tool "[verification-before-completion] This commits to $slug through the GitHub API, so this checkout's git hooks never run on the change: make it in the checkout and commit and push it with git. If the owner wants the hooks skipped, they make the change themselves. Nothing was written."
      exit 0
    done < <(git -C "$r" remote -v 2>/dev/null)
  done
  shopt -u nocasematch
}

re='"tool_name"[[:space:]]*:[[:space:]]*"Bash"'
if [[ $INPUT =~ $re ]]; then
  re='"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'; [[ $INPUT =~ $re ]] || pass
  # The command as the shell reads it: decoded, so a commit on a later line counts, and with heredoc bodies (data) dropped.
  CMD=$(no_heredocs "$(unescape_json "${BASH_REMATCH[1]}")")
  cre='(^|[;&|])[^;&|]*(^|[^[:alnum:]_.-])(git([[:space:]<>]+[^[:space:];&|]+)*[[:space:]]+(commit|push)|gh'"$GH_OPTS"'[[:space:]]+pr[[:space:]]+create)([^[:alnum:]_-]|$)'   # from a part's start: one scan per part, not one per git
  J=${CMD//$'\\\n'/}; J=${J//\$\'/\'}; J=${J//\$\"/\"}; IFS=$'\\"\'' read -r -d '' -a jw <<< "$J" || :; printf -v J '%s' "${jw[@]}"   # escapes and quotes dropped, continued lines joined: git com\mit is a commit to bash (split, not ${J//[…]/}: that takes seconds on a long command in a UTF-8 locale)
  COMMIT=; [[ $CMD =~ $cre || $J =~ $cre ]] && COMMIT=1
  # A gh api write that commits: the contents or git endpoints with a method or fields, or GraphQL's createCommitOnBranch.
  # A createCommitOnBranch naming its branch by id, or reading its query from a file (-F query=@f, --input f), counts as
  # one to the checkout's own repo (no repo in sight); other gh api writes (issues, pull requests) commit nothing and pass.
  # Only the gh api call itself counts (a command start, env assignments and gh's own options allowed before api, up to
  # the next ; & | or line).
  API=; SLUGS=; nl=$'\n'; R=${CMD//$'\\\n'/}; [ "$R" = "$CMD" ] || R+=$nl$CMD   # a continued line joins, or not after a # comment: both readings
  [[ $R != *gh*api* ]] || R=$(quoted_words "$CMD")$nl$R   # and with a quoted ; & | splitting nothing
  call="(^|[(])[[:space:]]*([A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*[[:space:]]+)*gh${GH_OPTS}[[:space:]]+api[[:space:]].*"
  path='repos/([^/[:space:]"'"'"']+/[^/[:space:]"'"'"']+)/(contents|git)/'
  named='repositoryNameWithOwner[^[:alnum:]]*([[:alnum:]_.-]+/[[:alnum:]_.-]+)'
  IFS=$';&|\n' read -r -d '' -a calls <<< "$R" || :   # split once: cutting each call off the text takes seconds on a long one
  for s in "${calls[@]}"; do
    [[ $s == *api* && $s =~ $call ]] || continue
    G=${BASH_REMATCH[0]}   # the whole call: a method or field may come before api
    if [[ $G =~ $path ]]; then s=${BASH_REMATCH[1]}; gh_writes "$G" && { API=1; SLUGS+=$s$nl; }
    else
      # A query read from a file (-F query=@f, --input f) counts by the file's text.
      q=$G; re='(query=@|--input[[:space:]]+)([[:alnum:]._/+-]+)'
      if [[ $G =~ $re ]]; then f=${BASH_REMATCH[2]}; case $f in /*) ;; *) d=$(project_dir); f=${d:-.}/$f ;; esac; q="$G $(cat "$f" 2>/dev/null)"; fi
      if [[ $q == *createCommitOnBranch* ]]; then
        API=1; [[ $q =~ $named ]] && SLUGS+=${BASH_REMATCH[1]}$nl || SLUGS+='{owner}/{repo}'$nl   # no repo in sight: the checkout's own
      fi
    fi
  done
  # Any other client naming a repo's contents or git API endpoint commits through it, unless the call is a plain curl
  # read. Quotes are dropped, after a quoted word naming the API has its & turned into _ so a query cannot cut the URL in
  # two; no quotes are paired across words, so a stray one (an apostrophe in a comment) joins nothing.
  # shortcut: a curl read with a header holding spaces (an auth header) counts as a write; use gh api for reads.
  U=$CMD; ure="\"[^\"[:space:]]*api\\.github\\.com/repos/[^\"[:space:]]*&[^\"[:space:]]*\"|'[^'[:space:]]*api\\.github\\.com/repos/[^'[:space:]]*&[^'[:space:]]*'"
  while [[ $U =~ $ure ]]; do m=${BASH_REMATCH[0]}; U=${U//"$m"/${m//&/_}}; done   # each pass removes an &, so it ends
  IFS=$'"\'' read -r -d '' -a uw <<< "$U" || :; printf -v U '%s' "${uw[@]}"; url='api\.github\.com/repos/([^/[:space:]]+/[^/[:space:]]+)/(contents|git)/'
  # [c]url: the same text, kept off test-drift's network-call scan, since this line only reads a command.
  ro='([[:space:]]+(-[sSLf]+|-H[[:space:]]+[^[:space:]]+|-o[[:space:]]+[^[:space:]]+|2>/dev/null))*'
  readc="^[[:space:]]*[c]url${ro}[[:space:]]+https://api\\.github\\.com/repos/[^[:space:]]+${ro}[[:space:]]*\$"
  IFS=$';&|\n' read -r -d '' -a usegs <<< "$U" || :
  for s in "${usegs[@]}"; do
    [[ $s =~ ^[[:space:]]*(echo|printf|grep|rg|git|gh[[:space:]]+pr)([[:space:]]|$) ]] && continue   # text naming the URL, not a call to it
    [[ $s =~ $url ]] || continue
    s2=${BASH_REMATCH[1]}; [[ $s =~ $readc ]] && continue
    API=1; SLUGS+=$s2$nl
  done
  QC=; [ -n "$COMMIT" ] || { QC=${J//[;&|]/_}; [[ $QC != "$J" && $QC =~ $cre ]] || QC=; }   # a commit once no ; & | splits (git -C "a&b" commit): decided on Q, where a quoted or escaped one splits nothing
  # Nothing to check below without a commit, push, API write or hooks-path setting: pass before the quotes are read.
  shopt -s nocasematch; [[ -n $COMMIT$API$QC || $J == *core.hookspath* || $J == *git-commit* || $J == *git-push* ]] || pass; shopt -u nocasematch
  # Skipping the git hooks is refused every time. Quoted text is a message, not a flag, so each quoted span and escaped
  # character becomes _Q_ (part of its word), except a quoted path to git-commit or git-push, which runs as one. Text after a
  # # stays readable, since it may be no comment (${x:- #}, `echo #`): its quotes pair with nothing, and a flag it names on
  # the commit's own line is refused. A redirect is no word to git, a continued line joins and a newline ends a command like `;`.
  # shortcut: a quoted or escaped flag, subcommand or key goes unread here, as can one behind quotes that a look-alike #
  # splits; the git wrapper sees them. Read quotes as bash does if Codex ever needs it.
  Q=$(printf '%s' "${CMD//$'\\\n'/}" | awk 'BEGIN { RS = "\001" } { $0 = "\n" $0
    gsub(/\\.|"([^"\\]|\\.)*"|\047[^\047]*\047|[ \t\n;&|()]#[^\n]*/, "\002&\003"); n = split($0, p, "\002"); t = r = p[1]
    for (i = 2; i <= n; i++) { v = r; k = index(p[i], "\003"); q = substr(p[i], 1, k - 1); r = substr(p[i], k + 1)
      if (q ~ /^[ \t\n;&|()]#/) { gsub(/\/["\047]?git-(commit|push)(\.exe)?["\047]/, "/git-commit ", q); gsub(/["\047\\]/, "_", q) }
      else if (q ~ /^["\047]((\$\([^)]*\)|[^ \t\n])*\/)?git-(commit|push)(\.exe)?["\047]$/ && (q ~ /\// || v ~ /\/$/)) q = "/git-commit"
      else q = "_Q_"
      t = t q r }
    gsub(/[0-9&]*[<>]+[&|]?[ \t]*[^ \t\n;&|<>()]*/, " ", t); printf "%s", t }') || Q=$CMD; Q=${Q//$'\n'/;}
  [[ -z $QC || ! $Q =~ $cre ]] || COMMIT=1
  opt='([[:space:]]+(-[Cc][[:space:]]+[^[:space:];&|]+|--(git-dir|work-tree|namespace|super-prefix|config-env|attr-source|shallow-file)[[:space:]]+[^[:space:];&|]+|-[^[:space:];&|]+))*'   # git's own options (those that take a separate value with it), before its subcommand
  sub="(^|[;&|])[^;&|]*git${opt}[[:space:]]+"   # from a part's start: one try per part, not one per git, each scanning to the part's end
  nv="${sub}(commit|push)(\.exe)?([[:space:]]+[^;&|]*)?[[:space:]]--no-veri(f(y)?)?([[:space:];&|)]|$)"   # git takes a unique prefix (--no-ver is ambiguous with --no-verbose); git for Windows drops a command's .exe
  n="${sub}commit(\.exe)?([[:space:]]+[^;&|]*)?[[:space:]]-[^-_[:space:];&|mFCctSu]*n"   # up to a letter that takes a value
  hp="${sub}(-c[[:space:]]*|--config-env[=[:space:]]+)(core\.hookspath|include[^[:space:];&|=]*\.path)[^[:space:];&|]*${opt}[[:space:]]+(commit|push)([^[:alnum:]_-]|$)"   # on this commit or push only, not commit-tree or commit-graph
  # The hooks turned off for every later commit: the path unset, or pointed at /dev/null. Setting it (the setup command) is not one.
  cfg="${sub}config([[:space:]]+[^;&|]*)?[[:space:]]((--unset(-all)?|unset)([[:space:]]+-[^[:space:];&|]+)*[[:space:]]+core\.hookspath|core\.hookspath[[:space:]]+/dev/null)([[:space:];&|)]|$)"
  # HOME or XDG_CONFIG_HOME (git's global config) or XDG_CACHE_HOME (the session's records) named in the call moves what the git wrapper
  # compares with; one meant for another command on the call counts too. The wrapper cannot see it, so NAME= is also looked for with
  # every quote dropped (J), however they pair: quoted text holding HOME= is refused with it (write it in a heredoc or a file).
  home='(^|[[:space:];&|(])(HOME|XDG_(CONFIG|CACHE)_HOME)([^[:alnum:]_]|$)'; set='(^|[^[:alnum:]_])(HOME|XDG_(CONFIG|CACHE)_HOME)='
  hpx=; [[ -n $COMMIT && ( $Q =~ $home || $J =~ $set ) ]] && hpx=1   # variable names are case-sensitive
  shopt -s nocasematch; [[ $Q == *core.hookspath* || $Q == *include* ]] && [[ $Q =~ $hp || $Q =~ $cfg ]] && hpx=1; shopt -u nocasematch
  # A dashed git-commit or git-push (git's own folder, git --exec-path) runs past hooks/git-wrapper/git: refused in any
  # part but one that only names it (echo, printf, grep, rg, man, git, gh).
  # shortcut: one inside $(…) in such a part, a quoted bare name, a partly quoted or escaped name, a quoted path with a space, or one spelled through a glob or a variable (git-commi[t], git-$c), is not seen.
  dash='(^|[^[:alnum:].-])git-(commit|push)(\.exe)?([^[:alnum:]_.-]|$)'; txt='^[[:space:]]*(echo|printf|grep|rg|man|git|gh)([[:space:]]|$)'
  shopt -s nocasematch; if [[ $Q =~ $dash ]]; then IFS=';&|' read -ra ps <<< "$Q"; for s in "${ps[@]}"; do [[ $s =~ $dash && ! $s =~ $txt ]] && hpx=1; done; fi; shopt -u nocasematch
  if [[ -n $hpx || ( -n $COMMIT && ( $Q =~ $nv || $Q =~ $n ) ) ]]; then
    deny_tool "[verification-before-completion] This command skips the repo's git hooks (--no-verify, -n, -c core.hooksPath, git config core.hooksPath, HOME, XDG_CONFIG_HOME or XDG_CACHE_HOME on the call (HOME= in quoted text counts: write a message or body that holds it in a heredoc or a file), or a dashed git-commit or git-push), the checks every commit and push must pass: run it without that and fix what the hooks report. If the owner wants the hooks skipped, they run the command themselves. Nothing in this command ran."
    exit 0
  fi
  while IFS= read -r s; do [ -z "$s" ] || api_commit "$s"; done <<< "$SLUGS"
  [ -n "$COMMIT$API" ] || pass
  # The git hooks this session started with (superpowers-session-start.sh records them): weaker now, and a commit or
  # push would skip them however they were turned off (a quoted value, an edited .git/config, a deleted hook file).
  # Every recorded repo is checked, not only the one committed to: the shell's folder carries over between calls and a
  # command can hide its target (sh -c, eval), so no pattern can name it safely.
  if [ -n "$COMMIT" ] && input_sid; then
    for f in "$HOOK_CACHE/pwf-hooks/$SID"/*; do
      [ -f "$f" ] || continue
      top=; was=; names=; { read -r top; read -r was; names=$(cat); } < "$f"
      # Hooks turned on after the record (this repo's own SessionStart runs alongside it): record them from now on.
      if [ -z "$names" ]; then
        now=$(hooks_state "$top") && [ "$now" != "$was" ] || continue
        printf '%s\n%s\n' "$top" "$now" > "$f"; was=${now%%$'\n'*}; names=${now#"$was"}; names=${names#$'\n'}
        [ -n "$names" ] || continue
      fi
      now=$(hooks_state "$top") || continue
      why=; [ "${now%%$'\n'*}" = "$was" ] || why="hooks folder $was is now ${now%%$'\n'*}"
      # Each recorded hook keeps its name, its executable bit and its content: an edited hook would run on the very commit
      # or push that carries it (the pre-push hook is the review), so any change waits for a new session, which records afresh,
      # unless origin's main branch already holds it (hook_on_main).
      while IFS= read -r h; do
        [[ $'\n'$now$'\n' == *$'\n'"$h"$'\n'* ]] && continue
        hn=${h%% *}
        if [ "$hn" = "$h" ]; then   # a record from before hashes were kept: the name is enough
          printf '%s\n' "$now" | awk -v n="$hn" '$1 == n { f = 1 } END { exit !f }' || why="${why:+$why; }$hn is gone or not executable"
        elif printf '%s\n' "$now" | awk -v n="$hn" '$1 == n { f = 1 } END { exit !f }'; then hook_on_main "$top" "$was" "$hn" "$now" || why="${why:+$why; }$hn changed"
        else why="${why:+$why; }$hn is gone or not executable"; fi
      done <<< "$names"
      [ -n "$why" ] || { [ "$now" = "$was"$'\n'"$names" ] || printf '%s\n%s\n' "$top" "$now" > "$f"; continue; }   # stronger: the new baseline
      deny_tool "[verification-before-completion] $top's git hooks changed since this session started ($why), so commits and pushes are refused until they are back. Put them back; to accept the change on purpose (a hooks folder switched, git-lfs hooks replaced), start a new session, which records the hooks afresh (/clear keeps the record); if the owner wants them off, they commit and push themselves. Nothing in this command ran."; exit 0
    done
  fi
else
  re='"tool_name"[[:space:]]*:[[:space:]]*"mcp__[^"]*(create_pull_request|push_files|create_or_update_file|delete_file)"'; [[ $INPUT =~ $re ]] || pass   # only the tools the hook row names: the matcher is the harness's, and a TaskStop call once reached here
fi
# A GitHub file tool commits through the API, where no git hook runs (api_commit); any other write is asked once, like a commit.
re='"tool_name"[[:space:]]*:[[:space:]]*"mcp__[^"]*(push_files|create_or_update_file|delete_file)"'
if [[ $INPUT =~ $re ]]; then
  slug=; for k in owner repo; do re="\"$k\"[[:space:]]*:[[:space:]]*\"([^\"]*)\""; [[ $INPUT =~ $re ]] && slug="${slug:+$slug/}${BASH_REMATCH[1]}"; done
  api_commit "$slug"
fi
gate_asked pwf-verify-gate || skill_gate_open verification-before-completion && pass
gate_deny pwf-verify-gate "[verification-before-completion] A commit, push, pull request or GitHub API write says the work is in a state: load $CFG_PLUGIN:verification-before-completion first and run its gate (the full check, fresh, its output read). Committing work in progress on request, or already verified another way: say so and run it again. Nothing in this call ran: send all of it again, not only the part that commits. Asked once per session."
exit 0
