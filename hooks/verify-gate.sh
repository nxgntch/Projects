#!/bin/bash
# verification-before-completion: PreToolUse hook on Bash, on a pull request tool call and on a GitHub file tool
# (push_files, create_or_update_file, delete_file). In a session that never loaded verification-before-completion, the
# first git commit, git push, pull request, file-tool write or gh api commit is denied with one line naming the skill, and so is the
# rest of its parallel batch; the next one after the refusal reached the transcript goes through. Codex reads the same hooks.json but has no Skill tool, so there it asks once per session
# whatever was loaded. Denied every time, loaded or not: a commit or push that skips the git hooks (--no-verify, commit's
# -n, -c core.hooksPath), a git config that unsets core.hooksPath or points it at /dev/null, a commit or push in the same
# call as a change that weakens the hooks, a commit or push once the git hooks the session started with (or turned on since) are weaker
# (superpowers-session-start.sh records them), and an API commit (a file tool, or a gh api write to the contents or git
# endpoints or GraphQL's createCommitOnBranch, or another client naming those endpoints other than a plain curl read;
# a createCommitOnBranch with no repo in sight counts as the checkout's own) to a repo the checkout pushes to when the
# checkout has a hooks path (the API runs no git hook).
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

# hooks_hold <value>: succeeds when the folder a core.hooksPath value names (relative to a recorded repo, or the
# project's repo when none was recorded) is the recorded hooks folder, or, where no hook was recorded, holds at least one.
# shortcut: any recorded repo counts, not only the one the git config writes to; narrow it if a session ever spans several.
held=$'\n'   # the values hooks_hold found holding, one a line: a command repeating a set checks (and forks for) each value once
hooks_hold() {
  local v=$1 f top was names d any=
  # setre admits only letters, digits and . _ / + - (escapes resolved first, as bash does), so this sees plain paths (a ~ or $PWD value never gets here: the hook
  # cannot know what the shell expands it to); a _Q_ in one is a quoted part.
  case $v in *_Q_*) return 1 ;; esac   # a quote anywhere in it
  [[ $held != *$'\n'"$v"$'\n'* ]] || return 0   # one that does not hold ends the hook, so only a holding one comes back
  input_sid || SID=
  for f in "$HOOK_CACHE/pwf-hooks/$SID"/* ''; do
    if [ -n "$f" ]; then [ -f "$f" ] || continue; { read -r top; read -r was; names=$(cat); } < "$f"; any=1
    else [ -z "$any" ] || continue; d=$(project_dir); top=$(git -C "${d:-.}" rev-parse --show-toplevel 2>/dev/null) || return 1; names=; fi
    case $v in /*) d=$v ;; *) d=$top/$v ;; esac
    if [ -n "$names" ]; then   # the recorded folder itself: a look-alike of stubs with the same names is no stronger
      [ "$(cd "$d" 2>/dev/null && pwd -P)" = "$(cd "$was" 2>/dev/null && pwd -P)" ] && { held+=$v$'\n'; return 0; }
    else [ -z "$(hook_files "$d")" ] || { held+=$v$'\n'; return 0; }; fi
  done
  return 1
}

re='"tool_name"[[:space:]]*:[[:space:]]*"Bash"'
if [[ $INPUT =~ $re ]]; then
  re='"command"[[:space:]]*:[[:space:]]*"(([^"\\]|\\.)*)"'; [[ $INPUT =~ $re ]] || pass
  # The command as the shell reads it: decoded, so a commit on a later line counts, and with heredoc bodies (data) dropped.
  # A body no line closes is no body (a shift, a <<WORD in quotes): its lines are read as commands.
  # shortcut: lines are read one at a time, so a <<WORD in a # comment or in quoted text starts a body here when a later
  # line is that word, and a start line continued with a backslash has its next line read as body; read heredocs in the
  # quote reader below if one is ever used.
  CMD=$(printf '%s\n' "$(unescape_json "${BASH_REMATCH[1]}")" | awk '
    w != "" { t = $0; if (tabs) sub(/^\t+/, "", t); if (t == w) { w = ""; n = 0 } else b[n++] = $0; next }
    { print }
    match($0, /(^|[^<])<<-?[ \t]*("[^"]+"|\047[^\047]+\047|\\?[^ \t"\047\\;&|<>()]+)/) {
      w = substr($0, RSTART, RLENGTH); tabs = w ~ /^[^<]?<<-/; sub(/^[^<]?<<-?[ \t]*/, "", w); gsub(/^["\047\\]|["\047]$/, "", w) }
    END { for (i = 0; i < n; i++) print b[i] }')
  cre='(^|[;&|])[^;&|]*(^|[^[:alnum:]_.-])(git([[:space:]<>]+[^[:space:];&|]+)*[[:space:]]+(commit|push)|gh'"$GH_OPTS"'[[:space:]]+pr[[:space:]]+create)([^[:alnum:]_-]|$)'   # from a part's start: one scan per part, not one per git
  J=${CMD//$'\\\n'/}; J=${J//\$\'/\'}; J=${J//\$\"/\"}; IFS=$'\\"\'' read -r -d '' -a jw <<< "$J" || :; printf -v J '%s' "${jw[@]}"   # escapes and quotes dropped, continued lines joined: git com\mit is a commit to bash (split, not ${J//[…]/}: that takes seconds on a long command in a UTF-8 locale)
  COMMIT=; [[ $CMD =~ $cre || $J =~ $cre ]] && COMMIT=1
  QC=; [ -n "$COMMIT" ] || { QC=${J//[;&|]/_}; [[ $QC != "$J" && $QC =~ $cre ]] || QC=; }   # a commit once no ; & | splits (git -c "a.b=x;y" commit): decided on the quote reading below, where a quoted or escaped one splits nothing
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
  # Nothing to check below without a commit, push, API write or hooks-path setting: pass before the quote-stripping, which is slow on a long command.
  shopt -s nocasematch; [[ -n $COMMIT$API$QC || $J == *core.hookspath* || $J == *git-commit* || $J == *git-push* ]] || pass; shopt -u nocasematch
  # Skipping the git hooks is refused every time. Quoted text is a message, not a flag, so it is dropped first (and kept
  # as part of its word in a third reading: git c''ommit, '--no-verify', core.hooks''Path, $'config'); `sub`
  # reaches git's subcommand past its own options, so `git log --grep commit -n 5` is no commit. A quoted word that starts
  # like a flag or a GIT_DIR (git commit -m "-n…", "(GIT_DIR)") is read as one: a false refusal, rare in a message.
  # shortcut: a git config key or a GIT_DIR in braces (core.hooks{Path,Path},
  # {GIT_DIR,X}=…) or after a backtick, an escape inside $'…' ($'\x2d-no-verify'), an
  # apostrophe in a # comment or a $'…' string holding an escaped quote (each opens a span the reading below takes as
  # quoted; # is never read as a comment, since telling one from a # in ${…}, `…` or [[ =~ ]] takes a full shell reader),
  # quotes nested inside a double-quoted $(…) or `…` (read in a line, not nested), a flag ended by a backtick,
  # a commit after a `<<WORD` inside quoted text, and a commit inside a heredoc fed
  # to a shell (`bash <<EOF`) go unchecked here (on Claude Code, hooks/git-wrapper/git refuses them when git runs); add them if one is ever used. Hooks turned off any other way are caught
  # by the session's recorded hooks below: in a later call, or in this one when it also writes core.hooksPath or runs any
  # command other than a plain read on the hooks folder (see the record loop). shortcut: a hooks path reached through a
  # variable or a glob, or changed by git itself (checkout, restore, stash pop), is seen only at the next call's commit or push.
  # Quotes are read three times in one awk run, each reading a command of its own, so one refused on any is refused: as
  # main read them (a backslash is a plain character; a quote that never closes is a plain one) and as bash does (an
  # escaped character opens no quote; a span never closed stays as written), each span going across lines (a message
  # spans them) and becoming _Q_, so a quoted value still reads as a value; and as bash does with each span kept as part
  # of its word, its blanks, newlines, ; & | < > and backslashes as _ (so it splits nothing and makes no flag of its
  # own), a $ before a quote dropped ($'…', $"…"), a span never closed kept as so far. Then escapes resolve and a
  # continued line joins, as bash does, and a newline ends a command like `;`.
  Q=$(printf '%s' "$CMD" | awk 'BEGIN { RS = "\001" } { n = split($0, a, ""); for (k = 0; k < n && a[n - k] == "\\"; k++) ;
    for (p = 0; p < 3; p++) { q = ""; off = ""; if (p < 2 && !index($0, "\047") && !index($0, "\"")) continue
      for (i = 1; i <= n; i++) { c = a[i]
        if (q != "") { if (c == "\\" && q == "\"") { c = a[++i]; if (c == "\n") c = "" } else if (c == q) { q = ""; if (p != 1) printf "_Q_"; continue }; if (p == 1 && c != "") printf "%s", index(" \t\n\r\f\v;&|<>\\", c) ? "_" : c }
        else if (c == "\\" && p) printf "%s%s", c, a[++i]
        else if ((c == "\047" || c == "\"") && !index(off, c)) { q = c; o = i }
        else if (p != 1 || c != "$" || (a[i + 1] != "\047" && a[i + 1] != "\"")) printf "%s", c
        if (i >= n && q != "") { if (p == 2) for (j = o; j <= n; j++) printf "%s", a[j]; else if (!p) { printf "%s", q; off = off q; i = o }; q = "" } }
      if (p < 2) printf "%s\n\n", (k % 2 ? "\\" : "") } } END { printf "x" }'); [[ $Q == *x ]] && Q=${Q%x} || Q=$CMD   # linear (a quote that never closes restarts the first reading once per kind; an odd run of trailing backslashes gets one more after the first reading, which keeps a lone one as itself, as main read it): a loop rescanning from the start is quadratic (the x keeps trailing newlines; without it, awk failed: the text as written)
  e=$'\x01'; c=$'\x02'; t=$'\x03'; Q=${Q//\\\\/$e}; [[ $Q == *\\ ]] && Q=${Q%\\}$t; Q=${Q//$'\\\n'/$c}; Q=${Q//\\[[:space:];&|<>0-9]/_Q_}; Q=${Q//\\/}; Q=${Q//$e/\\}; [[ $Q != *$c* ]] || Q=$Q$'\n'${Q//$c/}; Q=${Q//'>&'/'>'}; Q=${Q//'&>'/'>'}; Q=${Q//'<&'/'<'}; Q=${Q//'>|'/'>'}; [[ $Q != *$t* ]] || Q=${Q//$t/\\}$'\n'${Q//$t/}; Q=${Q//$c/$'\n'}   # escapes resolve once, before the lone-backslash and continued-line copies are made (marked by \x03 and \x02; a command holding those bytes only gains readings), and the redirect replacements run before the lone-backslash and split copies (a bash replacement slows as matches grow), after the joined copy (joining can make a pair), made only when a line continues; a redirect's & or | (2>&1, &>, >|) breaks no command; as bash does outside quotes: \\ is one backslash, a lone one at the end is itself or a continued line (the hook's read of the command drops trailing newlines: both readings checked), a continued line joins, or not after a # comment (both readings checked), an escaped blank, ;&|, <, > or digit is a quoted part (\>x is a value, not a redirect), another escape drops its backslash
  d=$(tr ';&|' '\n\n\n' <<< "$Q") && d=$(awk '!s[$0]++ { print } index($0, "\r") { gsub(/\r/, "_Q_"); if (!s[$0]++) print }' <<< "$d") || { d=$Q; [[ $d != *$'\r'* ]] || d=$d$'\n'${d//$'\r'/_Q_}; }; Q=${d//$'\n'/;}   # a CR: a blank to [[:space:]], part of a word to bash (-c a=x<CR>y push --no-verify), so a part with one is checked both ways; each part once (the readings, and a trailing \ copying them, repeat most; tr or awk failed: all), lines joined by ; only then: no check below spans a ; & or | but -n's, whose spans are false matches
  [[ $Q != *[\<\>]* ]] || { d=$(sed -E 's/(^|[[:space:];&|])([0-9]+|\{[A-Za-z_][A-Za-z0-9_]*\})[<>]+[[:space:]]*[^[:space:];&|<>()]*/\1 /g; s/[<>]+[[:space:]]*[^[:space:];&|<>()]*/ /g' <<< "$Q") && Q=$d; }   # a redirect is no word to git wherever it stands (push>/dev/null --no-verify, git>x push): dropped with its target (not a <(…) or >(…), whose command stays); digits are its stream only as a word of their own (x2>y is x2); sed failed: kept
  [[ -z $QC || ! $Q =~ $cre ]] || COMMIT=1
  opt='([[:space:]]+(-[Cc][[:space:]]+[^[:space:];&|]+|--(git-dir|work-tree|namespace|super-prefix|config-env|attr-source|shallow-file)[[:space:]]+[^[:space:];&|]+|-[^[:space:];&|]+|[0-9]*[<>]+[[:space:]]*[^[:space:];&|]+))*'   # git's own options (those that take a separate value with it) and redirects, before its subcommand
  sub="(^|[;&|])[^;&|]*git${opt}[[:space:]]+"   # from a part's start: one try per part, not one per git, each scanning to the part's end
  nv="${sub}(commit|push)(\.exe)?([[:space:]]+[^;&|]*)?[[:space:]]--no-veri(f(y)?)?([[:space:];&|)<>]|$)"   # git takes a unique prefix (--no-ver is ambiguous with --no-verbose); git for Windows drops a command's .exe
  n="${sub}commit(\.exe)?([[:space:]]+[^;&|]*)?[[:space:]]-([^-_[:space:]mFCctSu]|_Q_)*n"   # a quoted blank (_) ends the bundle; a closed quote's marker does not (-""n)
  hp="${sub}(-c[[:space:]]*|--config-env[=[:space:]]+)(core\.hookspath|include[^[:space:];&|=]*\.path)[^[:space:];&|]*${opt}[[:space:]]+(commit|push)([^[:alnum:]_-]|$)"   # on this commit or push only, not commit-tree or commit-graph
  # The hooks turned off for every later commit: the path unset, or pointed at /dev/null. Setting it (the setup command) is not one.
  cfg="${sub}config([[:space:]]+[^;&|]*)?[[:space:]]((--unset(-all)?|unset)([[:space:]]+-[^[:space:];&|]+)*[[:space:]]+core\.hookspath|core\.hookspath[[:space:]]+/dev/null)([[:space:];&|)<>]|$)"
  # A relative hooks path is found from the work tree, so a commit or push with the work tree or git dir moved (from a
  # subfolder) runs no hook: any --work-tree or --git-dir on one, or a GIT_WORK_TREE, GIT_DIR, GIT_COMMON_DIR or GIT_CONFIG* variable (a
  # config entry from the environment), HOME or XDG_CONFIG_HOME (git's global config) or XDG_CACHE_HOME (the session's records) starting a word in the call (unset GIT_DIR, grep GIT_DIR, GIT_CONFIG_NOSYSTEM=1 or a dotfiles repo's git --git-dir=~/.cfg --work-tree=~ commit too: false refusals). -c core.worktree=<path> on the commit is no move: git 2.43 runs the hook.
  # Run from inside the git dir (-C .git, a cd, pushd or env -C into .git or under it, or the shell already there), a push finds the path there.
  # shortcut: find -execdir, sudo -D or another command that picks git's folder is not seen here (hooks/git-wrapper/git, on Claude Code, sees the folder git runs in for find -execdir; not for sudo -D, as sudo often resets PATH); add it to gd if one is used.
  # shortcut: a git dir not named .git (--separate-git-dir) or reached through a variable is seen nowhere; name it here if one is used.
  wt="${sub}(--(work-tree|git-dir)(=[^[:space:];&|]*|[[:space:]]+[^[:space:];&|]+)|-C[[:space:]]+([^[:space:];&|]*/)?\.git(/[^[:space:];&|]*)?)${opt}[[:space:]]+(commit|push)([^[:alnum:]_-]|$)"; genv='(^|[[:space:];&|(])(GIT_(WORK_TREE|DIR|COMMON_DIR|CONFIG[A-Z_]*)|HOME|XDG_(CONFIG|CACHE)_HOME)([^[:alnum:]_]|$)'
  gd='(^|[^[:alnum:]_.-])((cd|pushd)[[:space:]]+(-[^[:space:];&|]*[[:space:]]+)*|env([[:space:]]+((-u|--unset)[[:space:]]+[^[:space:];&|]+|-[^[:space:];&|]*))*[[:space:]]+(-[[:alnum:]]*C|--chdir)(=|[[:space:]]*))([^[:space:];&|]*/)?\.git(/[^[:space:];&|]*)?([[:space:];&|)]|$)'; re='"cwd"[[:space:]]*:[[:space:]]*"([^"]*[/\\])?\.git([/\\][^"]*)?"'
  [[ -n $COMMIT && ( $INPUT =~ $re || ( $Q == *.git* && $Q =~ $gd ) ) ]] && hpx=1   # the shell's folder (Claude Code's cwd), or a cd in the call
  shopt -s nocasematch; [[ $Q == *core.hookspath* || $Q == *include* ]] && [[ $Q =~ $hp || $Q =~ $cfg ]] && hpx=1; shopt -u nocasematch; [[ -n $COMMIT && $Q =~ $genv ]] && hpx=1   # variable names are case-sensitive
  # A dashed git-commit or git-push (git's own folder, git --exec-path) runs past hooks/git-wrapper/git: refused in any
  # part but one that only names it (echo, printf, grep, rg, man, git, gh). shortcut: one inside $(…) in such a part, or spelled through a glob or a variable (git-commi[t], git-$c), is not seen.
  dash='(^|[^[:alnum:].-])git-(commit|push)(\.exe)?([^[:alnum:]_.-]|$)'; txt='^[[:space:]]*(echo|printf|grep|rg|man|git|gh)([[:space:]]|$)'
  shopt -s nocasematch; if [[ $Q =~ $dash ]]; then IFS=';' read -ra ps <<< "$Q"; for s in "${ps[@]}"; do [[ $s =~ $dash && ! $s =~ $txt ]] && hpx=1; done; fi; shopt -u nocasematch
  if [[ -n ${hpx-} ]] || [[ -n $COMMIT && ( $Q =~ $nv || $Q =~ $n || $Q =~ $wt ) ]]; then
    deny_tool "[verification-before-completion] This command skips the repo's git hooks (--no-verify, -n, -c core.hooksPath, git config core.hooksPath, a moved work tree or git dir, HOME or XDG_* on the call, or a dashed git-commit or git-push), the checks every commit and push must pass: run it without that and fix what the hooks report. If the owner wants the hooks skipped, they run the command themselves. Nothing in this command ran."
    exit 0
  fi
  ONE="[verification-before-completion] This command changes the repo's git hooks and commits or pushes in the same call, so the commit or push would skip them: change the hooks in a call of their own, or leave them. Nothing in this command ran. The part refused:"
  # A git config that touches core.hooksPath or core.worktree (or removes or renames a section), with a commit or push in the same call (the
  # record below is compared before the call runs): only plain forms pass, a read (get, --get or the bare name, a
  # redirect allowed here; the record loop below refuses one to a file) or a plain path to the session's recorded
  # hooks folder (any folder with a hook when none were recorded), so turning the hooks on passes. Anything else is
  # refused, since a pattern cannot read shell reliably: an unset, an option with a value, a value with anything but
  # letters, digits and . _ / + - (a quote anywhere, a backslash left after escapes are resolved (\\), a backtick, a
  # glob, ~ or $).
  if [ -n "$COMMIT" ]; then
    IFS=';&|' read -r -a segs <<< "${Q//$'\r'/_Q_}"   # a CR is part of a word to bash (as a quote: it is no plain path), not the blank [[:space:]] reads
    gitcfg="^.*git${opt}[[:space:]]+config([[:space:]]|$)"; anycfg='(^|[[:space:]])config([[:space:]]|$)'; section='(^|[[:space:]])(--)?(remove|rename)-section([[:space:]]|$)|(^|[[:space:]])(-e|--edit)([[:space:]]|$)'   # any section command (a quoted or renamed core escapes a narrower one), or an editor
    # Value-less options and read actions as git config -h (2.43) lists them.
    plain='--(no-)?(local|global|system|worktree|bool|int|bool-or-int|bool-or-str|path|expiry-date|fixed-value|null|name-only|includes|show-origin|show-scope|all)|--type=[a-z-]+|-z'
    reads='--get(-all|-regexp|-urlmatch|-color|-colorbool)?|get|-l|--list'
    cfgp="^[[:space:]]*git${opt}[[:space:]]+config([[:space:]]+($plain))*"; redirs='([[:space:]]+[0-9]*>[^[:space:]]*)*[[:space:]]*$'
    readre="${cfgp}(([[:space:]]+($reads))([[:space:]]+($plain|[^-[:space:]<>#][^[:space:]<>]*))*|([[:space:]]+($plain))*[[:space:]]+core\\.hookspath)${redirs}"
    setre="${cfgp}([[:space:]]+set)?([[:space:]]+($plain))*[[:space:]]+core\\.hookspath[[:space:]]+([[:alnum:]._/+-]+)${redirs}"   # a plain path only: no quote, backslash, backtick, glob, ~ or $
    # One grep each over all parts, not a =~ per part (bash compiles its pattern at every match: seconds on 120 KB), and
    # none when no part names config: the parts that are a git config naming either key or a section command, but no read.
    # A grep that fails (exit 2, not 1 for no match) adds a \001 line: refused, as the record loop below fails closed.
    shopt -s nocasematch; d=; [[ $Q != *config* ]] || d=$(printf '%s\n' "${segs[@]}" | grep -iE -e "$gitcfg" | grep -iE -e 'core\.(hookspath|worktree)' -e 'include[^[:space:];&|=]*\.path' -e "$section" | grep -viE -e "$readre"; r=("${PIPESTATUS[@]}"); for x in "${r[@]}"; do [ "$x" -le 1 ] || { echo $'\001'; break; }; done); shopt -u nocasematch
    [[ $d != *$'\001'* ]] || { deny_tool "$ONE a git config (grep failed, so the parts naming config could not be checked)."; exit 0; }
    while IFS= read -r s; do [ -n "$s" ] || continue
      shopt -s nocasematch; v=; w=; if [[ $s =~ $setre ]]; then v=${BASH_REMATCH[$(( ${#BASH_REMATCH[@]} - 2 ))]}; else w=1; fi; shopt -u nocasematch
      [ -z "$v" ] || hooks_hold "$v" || w=1
      [ -z "$w" ] || { read -r p <<< "$s"; deny_tool "$ONE ${p//_Q_/\"…\"}."; exit 0; }   # a quoted value shows as "…"
    done <<< "$d"
  fi
  while IFS= read -r s; do [ -z "$s" ] || api_commit "$s"; done <<< "$SLUGS"
  [ -n "$COMMIT$API" ] || pass
  # The git hooks this session started with (superpowers-session-start.sh records them): weaker now, and a commit or
  # push would skip them however they were turned off (a quoted value, an edited .git/config, a deleted hook file).
  # Every recorded repo is checked, not only the one committed to: the shell's folder carries over between calls and a
  # command can hide its target (sh -c, eval), so no pattern can name it safely.
  if [ -n "$COMMIT" ] && input_sid; then
    jk=; shopt -s nocasematch; [[ $J != *core.hookspath* ]] || jk=1; shopt -u nocasematch
    for f in "$HOOK_CACHE/pwf-hooks/$SID"/*; do
      [ -f "$f" ] || continue
      top=; was=; names=; { read -r top; read -r was; names=$(cat); } < "$f"
      # Hooks turned on after the record (this repo's own SessionStart runs alongside it): record them from now on.
      if [ -z "$names" ]; then
        now=$(hooks_state "$top") && [ "$now" != "$was" ] || continue
        printf '%s\n%s\n' "$top" "$now" > "$f"; was=${now%%$'\n'*}; names=${now#"$was"}; names=${names#$'\n'}; held=$'\n'   # only the recorded folder holds from now on: forget what any hooks folder held for
        [ -n "$names" ] || continue
      fi
      # A command naming the hooks folder (whole path parts, quotes dropped, escapes resolved as bash does outside quotes, a -f<path> or
      # --opt=<path> a write), or any git config naming core.hooksPath, passes only as a read, its command as written, a -C value one plain word or quoted span, with no @ in "…" (git -C 'x add ' rm, git -C {.,rm} add and git -C "$@" add are no git add): git add or status (diff, log and show can write through --output), the commit or push
      # itself (a message is data), a git config in the allow-list's plain forms above (no --file; a read with no quote before config), gh pr create, cat, ls,
      # head, tail or grep, with no redirect (one to an unquoted /dev/null, or a 2>&1, aside) or command substitution. A
      # write, a cd into it or anything else is refused. shortcut: a ; or newline inside a quoted message splits it, so such a message
      # naming the folder or a git config of core.hooksPath is refused too, as are one stuck to its flag (-m.githooks/x) and one with a < or > touching the folder's name or no space before its
      # >/dev/null; a path that never names the folder (cd .git && rm hooks/x, a variable, a glob, a NAME=<path> word, $'…' quoting, another
      # case on a case-insensitive disk), a write split off by a quoted ; | or newline (cp ";cat" .githooks/x), a command
      # joining one continued line and breaking after a # comment on another (each reading sees only all or none joined) or fed by a read (ls
      # .githooks | xargs cp x) is caught only at the
      # next call, by the hook's recorded content.
      rel=${was#"$top"/}; okre='^[[:space:]]*(git([[:space:]]+-C[[:space:]]+([[:alnum:]_./~+-]+|"[^"\\@]*"|'\''[^'\'']*'\''))?[[:space:]]+(add|status|commit|push)|gh[[:space:]]+pr[[:space:]]+create|cat|ls|head|tail|grep)([[:space:]]|$)'
      [[ -n $jk || $J == *"$rel"* ]] && {   # a command naming neither (J holds every word below, quotes and escapes dropped) has no part to check: no process starts
      C=${CMD//$'\r'/_Q_}; C=${C//\\\\/$e}; [[ $C == *#* ]] && C=${C//$'\\\n'/$'\n'}$'\n'${C//$'\\\n'/} || C=${C//$'\\\n'/}; C=${C//\\[;&|]/_}; C="${C//$e/\\\\} "; dup=$'s/([ \t])[0-9]?>&[0-9]+([ \t;&|]|$)/ \\2/g'   # as bash: a CR is part of a word (as for the parts above), a continued line joins, or not after a # comment (both readings checked when the text has a #), an escaped ;&| splits nothing; a 2>&1 copies a stream and writes no file (a space ends the text, so every copy of a match is one)
      [[ $C != *'>&'* ]] || C=$(sed -E "$dup; $dup" <<< "$C")   # one pass, linear; the second drops a copy right after another, whose blank the first took
      d=$(tr ';&|' '\n\n\n' <<< "$C") && d=$(awk '!s[$0]++' <<< "$d") && C=$d   # each part once, as above (tr or awk failed: all)
      IFS=$';&|\n' read -r -d '' -a hsegs <<< "$C" || :
      ts=("${hsegs[@]/#/ }"); ts=("${ts[@]/%/ }")   # each part with an unquoted redirect to /dev/null dropped (it writes nothing): a space or tab (bash's word breaks; not a CR, nor a Unicode space a UTF-8 [[:blank:]] matches) on both sides, each blank doubled so any copy of a match is one; one sed for all parts, not a rescan per redirect (sed failed: kept)
      [[ $C != */dev/null* ]] || { d=$(printf 'x %s \n' "${hsegs[@]}" | sed -E 's/[ \t]/&&/g; s#[ \t][0-9]?>>?[ \t]*/dev/null[ \t]# #g') && IFS=$'\n' read -r -d '' -a ts <<< "$d"; ts=("${ts[@]#x}"); }
      ss=("${hsegs[@]//\\\\/$e}"); ss=("${ss[@]//[\"\'\\]/}"); ss=("${ss[@]//$e/\\}"); isr=()   # each part with quotes and backslashes dropped (escapes resolved)
      for ri in $({ printf '%s\n' "${hsegs[@]}" | grep -naiE -e "$readre"; printf '%s\n' "${hsegs[@]%%[\"\']*}" | grep -naiE -e "$readre"; printf '%s\n' "${ss[@]}" | grep -naiE -e "$readre"; } | cut -d: -f1 | sort -n | uniq -c | awk '$1 == 3 { print $2 - 1 }'); do isr[ri]=1; done   # the parts that read as a plain git config read with their quotes, up to the first quote and without them: one match per reading (bash compiles a regex at each match; grep failed: no read)
      for i in "${!hsegs[@]}"; do q=${hsegs[i]}; s=${ss[i]}
        read -r -a words <<< "${s//[<>]/ }"; hit=; wr=; t=${ts[i]}   # a redirect splits a word: >.githooks/x>/dev/null names the folder
        for x in "${words[@]}"; do [[ $x == *"$rel"* ]] || continue
          if [[ $x == -[[:alpha:]]* ]]; then   # -f<hooks path> (-zf too) writes there; the name is matched literally (quoted)
            [[ $x =~ ^-[[:alpha:]]+"$rel"(/|$) || $x == */"$rel" || $x == */"$rel"/* ]] && { hit=1; wr=1; }
          else y=${x#--*=}; [[ $y == "$rel" || $y == "$rel"/* || $y == */"$rel" || $y == */"$rel"/* ]] && { hit=1; [ "$y" = "$x" ] || wr=1; }; fi   # a --opt=<hooks path> writes there
        done
        shopt -s nocasematch; [[ $s == *core.hookspath* && $s =~ $anycfg ]] && hit=1; shopt -u nocasematch   # any config naming the key, anywhere in the part ((git config …), command git config …, a config whose git a quoted ; split off; text naming one, as an echo or a read in $(…), is refused too): a quote the pairing misreads ($'it\'s') hides no hooks-path change (a section command it hides waits for the next call)
        rd=; if [ -n "$hit" ]; then [[ $q =~ $okre ]] && rd=1 || { v=; shopt -s nocasematch; if [ -n "${isr[i]-}" ]; then rd=1; elif [[ $q =~ $setre ]]; then v=${BASH_REMATCH[$(( ${#BASH_REMATCH[@]} - 2 ))]}; fi; shopt -u nocasematch; [ -z "$v" ] || ! hooks_hold "$v" || rd=1; }; fi   # git config: only the allow-list's plain forms, read with quotes, up to the first quote and without them (an empty quoted value is no read; a quoted -c value holding config --get makes no set or unset one), a set only to the recorded hooks (the quote pairing above can miss one). shortcut: so a read with a quoted git option (git -C "$PWD" config --get …) in a commit call is refused; tell a quoted path from a quoted fake config with a full quote reader if that read is ever needed
        [ -z "$hit" ] || { [ -z "$wr" ] && [ -n "$rd" ] && [[ $t != *[\<\>\`]* && $s != *'$('* ]] || { read -r p <<< "$q"; deny_tool "$ONE $p."; exit 0; }; }   # no redirect (but to /dev/null) or command substitution
      done; }
      now=$(hooks_state "$top") || continue
      why=; [ "${now%%$'\n'*}" = "$was" ] || why="hooks folder $was is now ${now%%$'\n'*}"
      # Each recorded hook keeps its name, its executable bit and its content: an edited hook would run on the very commit
      # or push that carries it (the pre-push hook is the review), so any change waits for a new session, which records afresh.
      while IFS= read -r h; do
        [[ $'\n'$now$'\n' == *$'\n'"$h"$'\n'* ]] && continue
        hn=${h%% *}
        if [ "$hn" = "$h" ]; then   # a record from before hashes were kept: the name is enough
          printf '%s\n' "$now" | awk -v n="$hn" '$1 == n { f = 1 } END { exit !f }' || why="${why:+$why; }$hn is gone or not executable"
        elif printf '%s\n' "$now" | awk -v n="$hn" '$1 == n { f = 1 } END { exit !f }'; then why="${why:+$why; }$hn changed"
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
