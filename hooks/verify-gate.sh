#!/bin/bash
# verification-before-completion: PreToolUse hook on Bash, on a pull request tool call and on a GitHub file tool
# (push_files, create_or_update_file, delete_file). In a session that never loaded verification-before-completion, the
# first git commit, git push, pull request, file-tool write or gh api commit is denied with one line naming the skill; a
# second one goes through. Codex reads the same hooks.json but has no Skill tool, so there it asks once per session
# whatever was loaded. Denied every time, loaded or not: a commit or push that skips the git hooks (--no-verify, commit's
# -n, -c core.hooksPath), a git config that unsets core.hooksPath or points it at /dev/null, a commit or push in the same
# call as a change that weakens the hooks, a commit or push once the git hooks the session started with (or turned on since) are weaker
# (superpowers-session-start.sh records them), and an API commit (a file tool, or a gh api write to the contents or git
# endpoints or GraphQL's createCommitOnBranch, or another client naming those endpoints other than a plain curl read;
# a createCommitOnBranch with no repo in sight counts as the checkout's own) to a repo the checkout pushes to when the
# checkout has a hooks path (the API runs no git hook).
# Always exits 0.
. "$(dirname "$0")/json.sh"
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

# hooks_hold <value>: succeeds when the folder a core.hooksPath value names (relative to a recorded repo, or the
# project's repo when none was recorded) is the recorded hooks folder, or, where no hook was recorded, holds at least one.
# shortcut: any recorded repo counts, not only the one the git config writes to; narrow it if a session ever spans several.
hooks_hold() {
  local v=$1 f top was names d any=
  # setre admits only letters, digits and . _ / + -, so this sees plain paths (a ~ or $PWD value never gets here: the hook
  # cannot know what the shell expands it to); a _Q_ in one is a quoted part.
  case $v in *_Q_*) return 1 ;; esac   # a quote anywhere in it
  input_sid || SID=
  for f in "$HOOK_CACHE/pwf-hooks/$SID"/* ''; do
    if [ -n "$f" ]; then [ -f "$f" ] || continue; { read -r top; read -r was; names=$(cat); } < "$f"; any=1
    else [ -z "$any" ] || continue; d=$(project_dir); top=$(git -C "${d:-.}" rev-parse --show-toplevel 2>/dev/null) || return 1; names=; fi
    case $v in /*) d=$v ;; *) d=$top/$v ;; esac
    if [ -n "$names" ]; then   # the recorded folder itself: a look-alike of stubs with the same names is no stronger
      [ "$(cd "$d" 2>/dev/null && pwd -P)" = "$(cd "$was" 2>/dev/null && pwd -P)" ] && return 0
    else [ -z "$(hook_files "$d")" ] || return 0; fi
  done
  return 1
}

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
  # A gh api write that commits: the contents or git endpoints with a method or fields, or GraphQL's createCommitOnBranch.
  # A createCommitOnBranch naming its branch by id, or reading its query from a file (-F query=@f, --input f), counts as
  # one to the checkout's own repo (no repo in sight); other gh api writes (issues, pull requests) commit nothing and pass.
  # Only the gh api call itself counts (a command start, env assignments allowed before it, up to the next ; & | or line).
  API=; SLUGS=; nl=$'\n'; R=$CMD
  call="(^|[;&|(${nl}])[[:space:]]*([A-Za-z_][A-Za-z0-9_]*=[^[:space:]]*[[:space:]]+)*gh[[:space:]]+api[[:space:]]+([^;&|${nl}]*)"
  path='repos/([^/[:space:]"'"'"']+/[^/[:space:]"'"'"']+)/(contents|git)/'
  w='(-X|--method)[[:space:]=]*(PUT|POST|PATCH|DELETE)|[[:space:]](-f|-F|--field|--raw-field|--input)[[:space:]=]'
  get='(-X|--method)[[:space:]=]*GET([[:space:]]|$)'   # fields with an explicit GET are query parameters: a read
  named='repositoryNameWithOwner[^[:alnum:]]*([[:alnum:]_.-]+/[[:alnum:]_.-]+)'
  while [[ $R =~ $call ]]; do   # each API call in the command, one after another
    G=${BASH_REMATCH[3]}; R=${R#*"${BASH_REMATCH[0]}"}
    if [[ $G =~ $path ]]; then s=${BASH_REMATCH[1]}; [[ " $G" =~ $w && ! $G =~ $get ]] && { API=1; SLUGS+=$s$nl; }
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
  # read. shortcut: a curl read with a header holding spaces (an auth header) counts as a write; use gh api for reads.
  U=${CMD//[\"\']/}; url='api\.github\.com/repos/([^/[:space:]]+/[^/[:space:]]+)/(contents|git)/'
  # [c]url: the same text, kept off test-drift's network-call scan, since this line only reads a command.
  readc='^[[:space:]]*[c]url([[:space:]]+(-[sSLf]+|-H[[:space:]]+[^[:space:]]+|-o[[:space:]]+[^[:space:]]+))*[[:space:]]+https://api\.github\.com/repos/[^[:space:]]+[[:space:]]*$'
  IFS=$';&|\n' read -r -d '' -a usegs <<< "$U" || :
  for s in "${usegs[@]}"; do
    [[ $s =~ ^[[:space:]]*(echo|printf|grep|rg|git)([[:space:]]|$) ]] && continue   # text naming the URL, not a call to it
    [[ $s =~ $url ]] || continue
    s2=${BASH_REMATCH[1]}; [[ $s =~ $readc ]] && continue
    API=1; SLUGS+=$s2$nl
  done
  # Nothing to check below without a commit, push, API write or hooks-path setting: pass before the quote-stripping, which is slow on a long command.
  shopt -s nocasematch; [[ -n $COMMIT$API || $CMD == *core.hookspath* ]] || pass; shopt -u nocasematch
  # Skipping the git hooks is refused every time. Quoted text is a message, not a flag, so it is dropped first; `sub`
  # reaches git's subcommand past its own options, so `git log --grep commit -n 5` is no commit.
  # shortcut: include.path, includeIf.*.path, GIT_CONFIG_* variables, a quoted flag ('--no-verify', -c "core.hooksPath=…"),
  # an abbreviated --no-verify (--no-verif), a commit after a `<<WORD` inside quoted text, and a commit inside a heredoc fed
  # to a shell (`bash <<EOF`) go unchecked here; add them if one is ever used. Hooks turned off any other way are caught
  # by the session's recorded hooks below: in a later call, or in this one when it also writes core.hooksPath or runs any
  # command other than a plain read on the hooks folder (see the record loop). shortcut: a hooks path reached through a
  # variable or a glob is seen only at the next call's commit or push.
  # Quotes go across lines (a message spans them) and become _Q_, so a quoted value still reads as a value; then a
  # continued line joins, and a newline ends a command like `;`.
  Q=$CMD; qre="'[^']*'|\"([^\"\\\\]|\\\\.)*\""
  while [[ $Q =~ $qre ]]; do Q=${Q/"${BASH_REMATCH[0]}"/_Q_}; done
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
  ONE="[verification-before-completion] This command changes the repo's git hooks and commits or pushes in the same call, so the commit or push would skip them: change the hooks in a call of their own, or leave them. Nothing in this command ran."
  # A git config that touches core.hooksPath (or removes or renames a section), with a commit or push in the same call (the
  # record below is compared before the call runs): only plain forms pass, a read (get, --get or the bare name, a
  # redirect allowed) or a plain path to the session's recorded hooks folder (any folder with a hook when none were
  # recorded), so turning the hooks on passes. Anything else is refused, since a pattern cannot read shell reliably: an
  # unset, an option with a value, a comment, a value with anything but letters, digits and . _ / + - (a quote anywhere,
  # an escape, a backtick, a glob, ~ or $).
  if [ -n "$COMMIT" ]; then
    IFS=';&|' read -r -a segs <<< "$Q"
    gitcfg="git${opt}[[:space:]]+config([[:space:]]|$)"; section='(^|[[:space:]])(--)?(remove|rename)-section[[:space:]]+core([[:space:]]|$)|(^|[[:space:]])(-e|--edit)([[:space:]]|$)'   # core's section, or an editor
    # Value-less options and read actions as git config -h (2.43) lists them.
    plain='--(no-)?(local|global|system|worktree|bool|int|bool-or-int|bool-or-str|path|expiry-date|fixed-value|null|name-only|includes|show-origin|show-scope|all)|--type=[a-z-]+|-z'
    reads='--get(-all|-regexp|-urlmatch|-color|-colorbool)?|get|-l|--list'
    cfgp="^[[:space:]]*git${opt}[[:space:]]+config([[:space:]]+($plain))*"; redirs='([[:space:]]+[0-9]*>[^[:space:]]*)*[[:space:]]*$'
    readre="${cfgp}(([[:space:]]+($reads))([[:space:]]+($plain|[^-[:space:]<>][^[:space:]<>]*))*|([[:space:]]+($plain))*[[:space:]]+core\\.hookspath)${redirs}"
    setre="${cfgp}([[:space:]]+set)?([[:space:]]+($plain))*[[:space:]]+core\\.hookspath[[:space:]]+([[:alnum:]._/+-]+)${redirs}"   # a plain path only: no quote, escape, backtick, glob, ~ or $
    for s in "${segs[@]}"; do
      shopt -s nocasematch; v=; w=
      if [[ $s =~ $gitcfg && ( $s == *core.hookspath* || $s =~ $section ) ]]; then
        if [[ $s =~ $readre ]]; then :
        elif [[ $s =~ $setre ]]; then v=${BASH_REMATCH[$(( ${#BASH_REMATCH[@]} - 2 ))]}
        else w=1; fi
      fi
      shopt -u nocasematch
      [ -z "$v" ] || hooks_hold "$v" || w=1
      [ -z "$w" ] || { deny_tool "$ONE"; exit 0; }
    done
  fi
  while IFS= read -r s; do [ -z "$s" ] || api_commit "$s"; done <<< "$SLUGS"
  [ -n "$COMMIT$API" ] || pass
  # The git hooks this session started with (superpowers-session-start.sh records them): weaker now, and a commit or
  # push would skip them however they were turned off (a quoted value, an edited .git/config, a deleted hook file).
  # Only the repo the call commits to is checked, when the call names it plainly (git -C <dir>, or the project folder,
  # with no cd); otherwise every recorded repo.
  if [ -n "$COMMIT" ] && input_sid; then
    target=; re="(^|[;&|])[[:space:]]*git[[:space:]]+-C[[:space:]]+([[:alnum:]._/+-]+)[[:space:]]+(commit|push)([[:space:];]|$)"
    k=0; IFS=';&|' read -r -a segs <<< "$Q"; for s in "${segs[@]}"; do [[ $s =~ git([[:space:]]+[^[:space:]]+)*[[:space:]]+(commit|push)([[:space:]]|$) ]] && k=$((k + 1)); done
    if [ "$k" = 1 ] && [[ ! $Q =~ (^|[[:space:];&|(])(cd|pushd|popd)([[:space:];&|)]|$) && ! $Q =~ (--git-dir|--work-tree|GIT_DIR|GIT_WORK_TREE) ]]; then   # one commit or push, no cd
      if [[ $Q =~ $re ]]; then d=${BASH_REMATCH[2]}
      elif [[ $Q =~ [[:space:]]-C([[:space:]]|$) ]]; then d=/nonexistent   # a -C this pattern cannot read: target unknown
      else d=$(project_dir); d=${d:-.}; fi
      target=$(git -C "$d" rev-parse --show-toplevel 2>/dev/null)
    fi
    for f in "$HOOK_CACHE/pwf-hooks/$SID"/*; do
      [ -f "$f" ] || continue
      top=; was=; names=; { read -r top; read -r was; names=$(cat); } < "$f"
      [ -z "$target" ] || [ "$target" = "$top" ] || continue
      # Hooks turned on after the record (this repo's own SessionStart runs alongside it): record them from now on.
      if [ -z "$names" ]; then
        now=$(hooks_state "$top") && [ "$now" != "$was" ] || continue
        printf '%s\n%s\n' "$top" "$now" > "$f"; was=${now%%$'\n'*}; names=${now#"$was"}; names=${names#$'\n'}
        [ -n "$names" ] || continue
      fi
      # A command naming the hooks folder (whole path parts, quotes dropped, however it is reached) passes only as a read:
      # git add/diff/status/log/show (or the commit or push itself: a message is data; a git config, which the allow-list
      # above judges), cat, ls, head, tail or grep with no
      # redirect. shortcut: a ; inside a quoted message splits it, so such a message naming the folder is refused too. A write, a cd into it or anything else is refused.
      rel=${was#"$top"/}; okre='^[[:space:]]*(git([[:space:]]+-C[[:space:]]+[^[:space:]]+)?[[:space:]]+(add|diff|status|log|show|commit|push|config)|gh[[:space:]]+pr[[:space:]]+create|cat|ls|head|tail|grep)([[:space:]]|$)'
      IFS=$';&|\n' read -r -d '' -a hsegs <<< "${CMD//[\"\']/}" || :
      for s in "${hsegs[@]}"; do
        read -r -a words <<< "$s"; hit=; wr=
        for x in "${words[@]}"; do x=${x##*[<>]}; y=${x#--*=}; [[ $y == "$rel" || $y == "$rel"/* || $y == */"$rel" || $y == */"$rel"/* ]] && { hit=1; [ "$y" = "$x" ] || wr=1; }; done   # a --opt=<hooks path> writes there
        [ -z "$hit" ] || { [ -z "$wr" ] && [[ $s =~ $okre && $s != *[\<\>\`]* && $s != *'$('* ]] || { deny_tool "$ONE"; exit 0; }; }   # no redirect or command substitution
      done
      now=$(hooks_state "$top") || continue
      why=; [ "${now%%$'\n'*}" = "$was" ] || why="hooks folder $was is now ${now%%$'\n'*}"
      # Each recorded hook: the same name and content, or a content change this call records (a commit: the index holds it;
      # a push alone: HEAD does), so an edited hook passes only as part of a reviewed change; an emptied one never does.
      inc=; act=push; chg=; [[ $Q =~ git([[:space:]]+[^[:space:];&|]+)*[[:space:]]+commit([[:space:];&|]|$) ]] && inc=1 && act=commit
      while IFS= read -r h; do
        [[ $'\n'$now$'\n' == *$'\n'"$h"$'\n'* ]] && continue
        hn=${h%% *}; cur=$(printf '%s\n' "$now" | sed -n "s/^$hn \([0-9a-f]*\)$/\1/p")
        [ -n "$cur" ] || { why="${why:+$why; }$hn is gone or not executable"; continue; }
        [ "$hn" != "$h" ] || continue   # a record from before hashes were kept: the name is enough
        hp=${was#"$top"/}/$hn
        if [ -n "$inc" ]; then had=$(git -C "$top" ls-files -s -- "$hp" 2>/dev/null | cut -d' ' -f2)
        else had=$(git -C "$top" rev-parse -q --verify "HEAD:$hp" 2>/dev/null); fi
        # An emptied or no-op hook (nothing but a shebang, comments, blank lines, exit 0, : or true) is weaker even when
        # recorded: the push would run it in place of the review it replaces.
        if [ -f "$was/$hn" ] && [ -z "$(sed -e '1{/^#!/d;}' -e '/^[[:space:]]*#/d' -e '/^[[:space:]]*$/d' -e '/^[[:space:]]*\(exit 0\|exit\|:\|true\)[[:space:]]*$/d' "$was/$hn")" ]; then
          why="${why:+$why; }$hn does nothing now"
        else [ "$had" = "$cur" ] && chg=1 || why="${why:+$why; }$hn changed and the $act does not record it"; fi
      done <<< "$names"
      [ -n "$why" ] || { [ -n "$chg" ] || [ "$now" = "$was"$'\n'"$names" ] || printf '%s\n%s\n' "$top" "$now" > "$f"; continue; }   # stronger: the new baseline (not a content change: it passes only while recorded)
      [ -z "$why" ] || { deny_tool "[verification-before-completion] $top's git hooks changed since this session started ($why), so commits and pushes are refused until they are back. Put them back; to accept the change on purpose (a hooks folder switched, git-lfs hooks replaced), start a new session, which records the hooks afresh (/clear keeps the record); if the owner wants them off, they commit and push themselves. Nothing in this command ran."; exit 0; }
    done
  fi
fi
# A GitHub file tool commits through the API, where no git hook runs (api_commit); any other write is asked once, like a commit.
re='"tool_name"[[:space:]]*:[[:space:]]*"mcp__[^"]*(push_files|create_or_update_file|delete_file)"'
if [[ $INPUT =~ $re ]]; then
  slug=; for k in owner repo; do re="\"$k\"[[:space:]]*:[[:space:]]*\"([^\"]*)\""; [[ $INPUT =~ $re ]] && slug="${slug:+$slug/}${BASH_REMATCH[1]}"; done
  api_commit "$slug"
fi
gate_asked pwf-verify-gate || skill_gate_open verification-before-completion && pass
gate_deny pwf-verify-gate "[verification-before-completion] A commit, push, pull request or GitHub API write says the work is in a state: load projects:verification-before-completion first and run its gate (the full check, fresh, its output read). Committing work in progress on request, or already verified another way: say so and run it again. Nothing in this call ran: send all of it again, not only the part that commits. Asked once per session."
exit 0
