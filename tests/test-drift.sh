#!/usr/bin/env bash
# What the docs and configs point at still exists, the docs agree with config/config.json, and shipped changes bump the version.
. "$(dirname "$0")/lib.bash"
v=$(json '["version"]' < .claude-plugin/plugin.json)
# Read every config value first: a missing key stops the test here under set -e, never as an empty loop.
NAME=$(get plugin.name)
RUNS=$(get hooks.run)
CURSOR_RUNS=$(get hooks.cursorRun)
SPECS=$(get paths.specs)
DATED="$SPECS/[0-9]*"   # dated specs record their day; an undated file there (the benchmark record) is kept current, so it is checked
PLANS=$(get paths.plans)
SHIPPED=$(get checks.shipped)
HOST_COMMANDS=$(get checks.hostCommands || true)
AUTHORIZED=$(get checks.authorizedUpstream || true)
UPSTREAM=$(get checks.upstreamOwners | paste -sd"|" -)
BRANCH=$(get plugin.branch)
RETIRED=$(get retiredHookScripts || true)
STEPS=$(get orchestrator.prompts)
SDD=$(get paths.sdd)
PY_SCRIPTS=$(get checks.python.scripts)
PY_TESTS=$(get checks.python.tests)
NODE=$(sed -n 's/.*"node": *">=\([0-9.]*\)".*/\1/p' orchestrator/package.json)
base=$(git merge-base HEAD "origin/$BRANCH") || fail "no origin/$BRANCH to compare against; run git fetch origin $BRANCH"
# The loops below split file lists on whitespace, so a tracked path with a space would be read as two paths.
HITS=$(git ls-files | grep '[[:space:]]' || true); [ -z "$HITS" ] || fail "tracked paths contain whitespace; rename them: $HITS"
# Every script: a file whose first line is a shebang (one awk reads every first line), plus any Python or shell file,
# so a sourced helper with no shebang (hooks/json.sh) is checked too.
SHEBANG=$(find skills hooks scripts -type f -exec awk 'FNR == 1 && /^#!/ { print FILENAME } { nextfile }' {} + | sort)
SCRIPTS=$( { echo "$SHEBANG"; find skills hooks scripts -type f \( -name '*.py' -o -name '*.sh' \); } | sort -u)
SETTINGS=$(get settings.hooks && get settings.scripts && get settings.internal)

# README install steps are rendered from config by sync-config.py (test-config.sh); they still name the installer's flags.
for f in $(grep -oE -- '--[a-z]+\)' scripts/install-cursor.sh | tr -d ')'); do
  grep -qF -- "$f" README.md || fail "README install steps omit install-cursor.sh $f"
done

for p in $(grep -rohE '\$\{?CLAUDE_PLUGIN_ROOT\}?/[A-Za-z0-9_./-]+' skills hooks scripts | sed 's/^[^/]*\///'); do
  [ -e "$p" ] || fail "\${CLAUDE_PLUGIN_ROOT}/$p is missing"
done

# Every hook script the config wires up, for any tool, exists, and README's Hooks list names it: no doc names a new
# script, so the pre-push review has none to check.
HOOKS_LIST=$(sed -n '/^### Hooks$/,/^#/p' README.md | grep '^- `' || true)
for s in $(echo "$RUNS $CURSOR_RUNS" | tr ' ' '\n' | grep '\.sh$' | sort -u); do
  [ -f "hooks/$s" ] || fail "hooks/$s is wired as a hook but missing"
  printf '%s\n' "$HOOKS_LIST" | grep -qF -- "- \`$s\`" || fail "hooks/$s is wired as a hook but README's Hooks list does not name it"
done
# ...and each mode a hook entry runs it in (observe.sh gate) is in that script's own line: a new mode of an existing script went undescribed once.
while read -r s modes; do
  for m in $modes; do
    case $m in claude|cursor) continue ;; esac
    printf '%s\n' "$HOOKS_LIST" | grep -F -- "- \`$s\`" | grep -qiwF -- "$m" || fail "hooks/$s $m is wired but README's Hooks entry for $s does not mention $m"
  done
done < <(printf '%s\n' "$RUNS" "$CURSOR_RUNS")
# ...and a hook the Cursor installer leaves out (a config row with no cursorRun) is named in README's line saying so.
ONLY=$(grep -F 'Claude Code and Codex only' README.md || true)
for s in $(python3 -I -c 'import json; print(" ".join(sorted({r["run"].split()[0] for r in json.load(open("config/config.json"))["hooks"] if "cursorRun" not in r})))'); do
  has "$ONLY" "\`$s\`"
done
# ...and every skill config skillTriggers names exists: skill-trigger.sh would name a skill nobody can load.
for s in $(python3 -I -c 'import json; print(" ".join(json.load(open("config/config.json")).get("skillTriggers", {})))'); do
  [ -f "skills/$s/SKILL.md" ] || fail "skillTriggers names $s, which is not a skill in skills/"
done
# ...and the rendered file goes with its key (sync-config leaves it in place when the key is gone), each line a pattern
# bash can compile: the hook's =~ returns 2 on a bad one, which reads as no match.
if [ -f hooks/skill-triggers.tsv ]; then
  python3 -I -c 'import json, sys; sys.exit("skillTriggers" not in json.load(open("config/config.json")))' ||
    fail "hooks/skill-triggers.tsv remains but config has no skillTriggers key: delete the file"
  while IFS=$'\t' read -r s p; do
    case $s in '#'*|'') continue ;; esac
    rc=0; [[ x =~ $p ]] || rc=$?
    [ "$rc" -ne 2 ] || fail "skillTriggers pattern for $s is not a bash ERE: $p"
  done < hooks/skill-triggers.tsv
fi
# Each "# config: <key>" line (sync-config writes its value) names a key config/config.json has: an unknown key stays as typed.
while IFS= read -r m; do
  mk=${m##*config:}; mk=${mk//[[:space:]]/}
  get "$mk" >/dev/null || fail "a # config: line names $mk, which config/config.json lacks: $m"
done < <(git grep -nE '=.*#[[:space:]]*config:[[:space:]]*[A-Za-z0-9_.]+[[:space:]]*$' -- . ':!tests' ':!config' ':!graphify-out' ":!$DATED" ":!$PLANS" || true)
# Hooks and shell skill scripts spell a configured path only on its own "# config: paths.<key>" line (comments aside).
# Python scripts are left out: "design-system" is also search.py's --design-system option; the paths.designSystem check below covers their mentions.
CODE=$(git ls-files hooks 'skills/*/scripts/*' | grep -vE '\.(py|md|csv|json|tsv)$')
while read -r pk pv; do
  bad=$(grep -nE "(^|[^A-Za-z0-9_.-])${pv//./\\.}(\$|[^A-Za-z0-9_-])" $CODE | grep -vE '^[^:]+:[0-9]+:[[:space:]]*#' |
    grep -vE "#[[:space:]]*config:[[:space:]]*paths\.$pk[[:space:]]*\$" || true)
  [ -z "$bad" ] || fail "paths.$pk ($pv) typed outside its # config: line:
$bad"
done < <(python3 -I -c 'import json; [print(k, v) for k, v in json.load(open("config/config.json"))["paths"].items()]')
# ...and name this plugin's skills through CFG_PLUGIN (hooks/json.sh), never a typed "<plugin.name>:".
bad=$(grep -nE "(^|[^A-Za-z0-9_-])$NAME:" $CODE | grep -vE '^[^:]+:[0-9]+:[[:space:]]*#' || true)
[ -z "$bad" ] || fail "$NAME: typed in hook or skill-script code; use \$CFG_PLUGIN: $bad"
# Docs that restate a hook limit say the configured number.
N=$(get limits.planNudgeEdits); grep -qF "($N+ tool calls" skills/planning-with-files/SKILL.md ||
  fail "planning-with-files' description must say ($N+ tool calls: the no-plan nudge counts limits.planNudgeEdits edits"
D=$(get limits.hookCacheDays); grep -qF "older than $D days" README.md ||
  fail "README's superpowers-session-start.sh line must say older than $D days (limits.hookCacheDays)"
grep -qF "or $N+ edits and no plan" README.md || fail "README's stop.sh line must say or $N+ edits and no plan (limits.planNudgeEdits)"
# Each limit is a whole number of at least 1 (a word breaks the hooks' tests), and the sync limit stays under the
# session-start hook's timeout, which would otherwise stop the hook before it prints the contract.
bad=$(python3 -I - <<'PY'
import json
c = json.load(open("config/config.json"))
for k, v in c["limits"].items():
    if isinstance(v, bool) or not isinstance(v, int) or v < 1:
        print("limits.%s is %r, not a whole number of at least 1" % (k, v))
t = [r["timeout"] for r in c["hooks"] if r["run"].split()[0] == "superpowers-session-start.sh"]
if any(c["limits"]["observeSyncSeconds"] >= x for x in t if isinstance(c["limits"]["observeSyncSeconds"], int)):
    print("limits.observeSyncSeconds must stay under the superpowers-session-start.sh timeout %s" % t)
PY
)
[ -z "$bad" ] || fail "$bad"
# ...and every hook script is wired, or sourced by one that is (json.sh, planning-env.sh): an unwired script never runs.
for f in hooks/*.sh; do s=${f#hooks/}
  echo "$RUNS $CURSOR_RUNS" | tr ' ' '\n' | grep -qx "$s" || grep -qE "^[^#]*(\.|source) .*/${s//./\\.}\"" hooks/*.sh ||
    fail "hooks/$s is neither wired in config/config.json hooks nor sourced by a hook"
done

for s in $(grep -ohE "\`($NAME:)?[a-z]+(-[a-z]+)*\`" hooks/contract.md | tr -d '`' | sed "s/^$NAME://") \
         $(git grep -ohE "$NAME:[a-z]+(-[a-z]+)*" -- '*.md' ":!$DATED" ":!$PLANS" | sed "s/^$NAME://"); do
  [ -d "skills/$s" ] || fail "skill $s is named in the docs but missing"
done
# A plugin-prefixed skill mention uses this plugin's name.
for t in $(git grep -ohE "\b[a-z]+(-[a-z]+)*:($(ls skills | paste -sd'|'))\b" -- $SHIPPED README.md AGENTS.md docs/README.md | sort -u); do
  [ "${t%%:*}" = "$NAME" ] || fail "$t should be $NAME:${t#*:}"
done

# This plugin ships no commands: a backticked /command is /<plugin>:<skill>, a bare skill, or a host built-in.
# Every tracked doc but dated specs, plans, the graph and eval cases (a case prompt's `POST /login` is no command).
COMMANDS=$(grep -ohE '(^|[[:space:]`("])/([a-z]+:)?[a-z][a-z-]*([^a-z/.:-]|$)' $(git ls-files '*.md' ":!$DATED" ":!$PLANS" ':!graphify-out' ':!evals/*/*') | grep -oE '/([a-z]+:)?[a-z][a-z-]*' | tr -d '/' | sort -u)
for c in $COMMANDS; do
  case "$c" in
    "$NAME":*) [ -d "skills/${c#*:}" ] || fail "/$c is not a skill of this plugin" ;;
    *:*) fail "/$c is not a /$NAME: command" ;;
    *) [ -d "skills/$c" ] || echo "$HOST_COMMANDS" | grep -qx "$c" || fail "/$c is neither a skill nor a host command" ;;
  esac
done
for c in $HOST_COMMANDS; do echo "$COMMANDS" | grep -qx "$c" || fail "checks.hostCommands lists $c, which no doc names"; done
[ -z "$(git ls-files commands)" ] || fail "this plugin ships no commands, but commands/ would add slash commands: make it a skill"

# The skill format (AGENTS.md "Skill format"): header keys, one-line description, title, then Rules, Method, Check, Red flags, Files.
skill_format() { python3 -I - "$(get checks.skillFrontmatter | paste -sd, -)" "$@" <<'PY'
import json, os, re, sys
allowed = {"name", "description"} | set(sys.argv[1].split(","))
def bad(f, why):
    print("FAIL: %s: %s" % (f, why)); sys.exit(1)
for d in sys.argv[2:]:
    d = d.rstrip("/"); f = d + "/SKILL.md"; lines = open(f, encoding="utf-8").read().split("\n")
    if lines[0] != "---" or "---" not in lines[1:]: bad(f, "no front matter")
    end = lines.index("---", 1); fm, body = lines[1:end], lines[end + 1:]
    if [l for l in fm if not re.match(r"[A-Za-z-]+:|\s", l)]: bad(f, "front matter is not closed by '---' after its keys")
    keys = [m.group(1) for m in (re.match(r"([A-Za-z-]+):", l) for l in fm) if m]
    if [k for k in keys if k not in allowed]: bad(f, "front matter key %s is not allowed" % [k for k in keys if k not in allowed][0])
    if ("name: " + os.path.basename(d)) not in fm: bad(f, "name is not the folder name")
    desc = [i for i, l in enumerate(fm) if l.startswith("description:")]
    if not desc: bad(f, "description missing")
    i = desc[0]; v = fm[i][len("description:"):].strip()
    if not v or v[0] in ">|" or (i + 1 < len(fm) and fm[i + 1][:1] in " \t"): bad(f, "description must be one line")
    if v[0] == '"':
        try: json.loads(v)
        except ValueError: bad(f, "description is not a valid double-quoted string")
    elif ": " in v or " #" in v or v[0] in "[]{}&*!|>'%@`#,?-": bad(f, "description must be plain words, or double-quoted when YAML would read it otherwise (': ', ' #', a leading symbol)")
    fence, heads, titles, rf, ruled, cur = "", [], [], [], False, None
    for j, l in enumerate(body):
        m = re.match(r" {0,3}(`{3,}|~{3,})", l)
        if m and (not fence or (m.group(1)[0] == fence[0] and len(m.group(1)) >= len(fence) and not l.strip().strip(m.group(1)[0]))):
            fence = "" if fence else m.group(1); continue
        if fence: continue
        if l.startswith("# "):
            titles.append(j)
        elif l.startswith("## "):
            cur = l[3:].strip(); heads.append(cur)
        elif cur == "Red flags" and l.startswith("|"):
            rf.append(l)
        if cur == "Rules" and re.match(r"(### )?1\. ", l): ruled = True
        if re.match(r"\s*(#{3,6}\s+)?([0-9]+\.|[-*])?\s*(\*\*)?(Use (for|when)|When to (use|apply)|Use this( \w+)* when|Choose this skill (only )?when|Overview)\b", l): bad(f, "when-to-use or overview text belongs in the description")
    if len(titles) != 1: bad(f, "needs exactly one '# ' title")
    after = [l for l in body[titles[0] + 1:] if l.strip()]
    if not after or after[0].startswith("#"): bad(f, "the title needs a one-line purpose under it")
    intro = "\n".join(body[titles[0] + 1:]).split("\n## ")[0].strip()
    intro = re.sub(r"\b(e\.g|i\.e|vs|etc)\.", "x", re.sub(r"`[^`]*`", "x", intro))
    if "\n\n" in intro or re.search(r'[.!?]\s+[A-Z*"(]', " ".join(intro.split())): bad(f, "the line under the title must be one sentence")
    if not re.fullmatch(r"Rules,Method,Check(,Red flags)?(,Files)?", ",".join(heads)): bad(f, "headings are %s, need Rules, Method, Check [, Red flags] [, Files]" % heads)
    if not ruled: bad(f, "Rules must be a numbered list: '1. ' items or '### 1. ' headings")
    seps = [x for x in rf if re.fullmatch(r"\|[\s:|-]*-[\s:|-]*", x.strip())]
    if "Red flags" in heads and not (rf and re.match(r"\|\s*Thought\s*\|\s*Reality\s*\|", rf[0]) and len(seps) == 1):
        bad(f, "Red flags needs exactly one '| Thought | Reality |' table")
    if any(n != "SKILL.md" for _, _, ns in os.walk(d) for n in ns) and "Files" not in heads: bad(f, "the folder has other files, so it needs a Files section")
PY
}
skill_format skills/*/ || exit 1
# Descriptions YAML would silently change or break are refused.
fx=$TMP
for desc in 'Use when x #y' '[Use when x]' '"Use when x' "'Use when x'"; do
  mkdir -p "$fx/s"; printf -- '---\nname: s\ndescription: %s\n---\n\n# S\n\nP.\n\n## Rules\n\n1. r\n\n## Method\n\nm\n\n## Check\n\nc\n' "$desc" > "$fx/s/SKILL.md"
  ! skill_format "$fx/s" >/dev/null || fail "the skill format check accepted description: $desc"
done
# An intro of more than one sentence, or when-to-use text in the body, is refused (AGENTS.md "Skill format").
skill_fx() { mkdir -p "$fx/s"; printf -- '---\nname: s\ndescription: Use when x\n---\n\n# S\n\n%s\n\n## Rules\n\n1. %s\n\n## Method\n\nm\n\n## Check\n\nc\n' "$1" "$2" > "$fx/s/SKILL.md"; }
skill_fx 'Use `a. B` here, e.g. the c one, vs. React, e.g. Git, i.e. Node, etc. Deno.' 'Use `bash` for scripts.'; skill_format "$fx/s" >/dev/null || fail "the skill format check refused a one-sentence intro or an ordinary rule"
for intro in 'One. Two.' 'One?  Two.' "$(printf 'One.\n\nTwo.')"; do
  skill_fx "$intro" r; ! skill_format "$fx/s" >/dev/null || fail "the skill format check accepted intro: $intro"
done
for rule in 'Use for x.' 'Choose this skill when x.' '**Overview:** x' "$(printf 'r\n\n### When to use\n\nx')"; do
  skill_fx P. "$rule"; ! skill_format "$fx/s" >/dev/null || fail "the skill format check accepted when-to-use rule: $rule"
done
for d in skills/*/; do
  n=$(basename "$d")
  for m in $(find "$d" -name '*.md'); do
    for p in $(grep -oE '(\.\./[a-z-]+/)?(references|scripts|templates)/[A-Za-z0-9_.-]+' "$m" | sort -u); do
      [ -e "$d$p" ] || [ -e "$(dirname "$m")/$p" ] || fail "$m points at missing $p"
    done
    for p in $(grep -ohE '`[A-Za-z0-9_.-]+\.(ts|sh|py|js)`' "$m" | tr -d '`' | sort -u); do
      [ -e "$(dirname "$m")/$p" ] || [ -e "${d}scripts/$p" ] || fail "$m names missing $p"
    done
  done
  for f in "$d"references/*; do
    [ -e "$f" ] || continue
    grep -q "references/$(basename "$f")" "$d/SKILL.md" || fail "$f is not linked from its SKILL.md"
  done
  for f in "$d"scripts/* "$d"templates/* $(find "$d" -maxdepth 1 -type f ! -name SKILL.md); do
    [ -f "$f" ] || continue  # skips a git-ignored scripts/__pycache__
    grep -rlF "$(basename "$f")" skills hooks scripts | grep -qvx "$f" || fail "$f is not mentioned by any doc or script"
  done
  # Only list items count (a credit line naming a file lists nothing); a folder other than references/, scripts/ and templates/ is one item, as `data/`.
  files=$(sed -n '/^## Files/,$p' "$d/SKILL.md" | grep -E '^[[:space:]]*[-*] ' || true)
  for f in "$d"references/* "$d"scripts/* "$d"templates/* $(find "$d" -maxdepth 1 -type f ! -name SKILL.md); do
    [ -f "$f" ] || continue
    printf '%s\n' "$files" | grep -qF "$(basename "$f")" || fail "$d""SKILL.md ## Files does not list $(basename "$f")"
  done
  for p in $(find "$d" -mindepth 2 -type f ! -path "${d}references/*" ! -path "${d}scripts/*" ! -path "${d}templates/*" | sed "s#^$d##; s#/.*#/#" | sort -u); do
    printf '%s\n' "$files" | grep -qF "\`$p\`" || fail "$d""SKILL.md ## Files does not list $p"
  done
done

# A heading followed by one of the same or a higher level has no content (code blocks skipped).
empty=$(awk 'FNR==1{h=0;c=0} /^```/{c=!c} c{next} /^#+ /{l=index($0," "); if (h && l<=hl) print FILENAME": "t; h=1; hl=l; t=$0; next} /[^[:space:]]/{h=0}' skills/*/SKILL.md hooks/contract.md)
[ -z "$empty" ] || fail "section with no content: $empty"

# Each planning file the contract's workflow table says a stage writes is named by one of that stage's skills.
while IFS='|' read -r _ stage skills out _; do
  for f in $(echo "$out" | grep -oE '[a-z_]+\.md`' | tr -d '`' | sort -u); do
    found=; for s in $(echo "$skills" | grep -oE '`[a-z-]+`' | tr -d '`'); do grep -rqF "$f" "skills/$s" 2>/dev/null && found=1; done
    [ -n "$found" ] || fail "hooks/contract.md: the$(echo "$stage" | sed 's/ *$//') stage writes $f, but no skill in its row names it"
  done
done < <(sed -n '/^## Default workflow/,/^## /p' hooks/contract.md | grep -E '^\| [^-|]' | tail -n +2)

# Every README table row whose first cell starts with `code` is read as a Layout path; start other tables' cells with plain text or a link.
for p in $(grep -E '^\| `' README.md | cut -d'|' -f2 | grep -oE '`[^`]+`' | tr -d '`'); do
  [ -e "$p" ] || fail "README layout lists missing $p"
done
# Every README Source row names the upstream commit it was last compared against, as a 7-character ID (AGENTS.md, Integrating an upstream repo, step 6).
rows=$(sed -n '/^| Source |/,/^$/p' README.md | grep -vE '^\| (Source|---) |^$' || true)
[ -n "$rows" ] || fail "README has no '| Source |' table (AGENTS.md, Integrating an upstream repo, step 6)"
! printf '%s\n' "$rows" | grep -vE '^\| [^|]+ \| [0-9a-f]{7} \|' || fail "README Source rows above have no 7-character reviewed-through commit ID (AGENTS.md, Integrating an upstream repo, step 6)"

# Every tracked file outside the repo root sits under a path in the README's Layout table (only that table), so the repo map's folder rows count it.
LAYOUT=$(sed -n '/^## Layout/,/^## /p' README.md | grep -E '^\| `' | cut -d'|' -f2 | grep -oE '`[^`]+`' | tr -d '`')
for t in $(git ls-files | grep /); do
  ok=0
  for p in $LAYOUT; do
    case "$p" in */) [ "${t#"$p"}" != "$t" ] && ok=1 ;; *) [ "$t" = "$p" ] && ok=1 ;; esac
  done
  [ "$ok" = 1 ] || fail "$t is under no README Layout row, so the repo map counts it nowhere"
done

# Every doc is linked from README.md, docs/README.md, AGENTS.md or its skill's SKILL.md, so a new one is findable; dated specs, eval cases and orchestrator samples are found by their tools,
# and a dated spec, a test or a script naming a path is no link.
orphan=$(SPECS=$SPECS python3 -I - <<'PY'
import os, posixpath, re, subprocess
files = [f for f in subprocess.check_output(["git", "ls-files", "-z"]).decode("utf-8").split("\0") if f and os.path.isfile(f)]
texts = {}
for f in files:
    if f.endswith(".md") and not f.startswith(("graphify-out/", os.environ["SPECS"] + "/")):
        try:
            texts[f] = open(f, encoding="utf-8").read()
        except (UnicodeDecodeError, OSError):
            pass
exempt = re.compile(r"README\.md$|" + re.escape(os.environ["SPECS"]) + r"/\d|evals/[^/]+/|orchestrator/baseline/samples/|graphify-out/")
for d in files:
    linkers = ("README.md", "docs/README.md", "AGENTS.md", "/".join(d.split("/")[:2]) + "/SKILL.md")
    if d.endswith(".md") and not exempt.match(d) and not any(
            f != d and f in linkers and (d in t or posixpath.relpath(d, posixpath.dirname(f) or ".") in t) for f, t in texts.items()):
        print(d)
PY
)
[ -z "$orphan" ] || fail "$(echo "$orphan" | head -1) is linked from none of README.md, docs/README.md, AGENTS.md or its skill's SKILL.md"

# Every relative link in a living doc resolves to a tracked file or folder (dated specs record their day, so a later move needs no edit there).
broken=$(SPECS=$SPECS python3 -I - <<'PY'
import os, posixpath, re, subprocess
files = [f for f in subprocess.check_output(["git", "ls-files", "-z"]).decode("utf-8").split("\0") if f]
known = set(files) | {"."}
for f in files:
    d = posixpath.dirname(f)   # posixpath: git's paths have / on Windows too, where os.path would answer with a backslash
    while d:
        known.add(d)
        d = posixpath.dirname(d)
dated = re.compile(re.escape(os.environ["SPECS"]) + r"/\d")
for f in files:
    if not f.endswith(".md") or dated.match(f) or not os.path.isfile(f):
        continue
    # Code is not a link: fenced blocks (``` or ~~~, indented or on a list item too, closed by the same character at least as long) and inline spans go first.
    text = re.sub(r"`[^`\n]*`", "", re.sub(r"(?ms)^[ \t]*(?:(?:[-*+]|\d+[.)])[ \t]+)?((`|~)\2\2+)[^`\n]*$.*?^[ \t]*\1\2*[ \t]*$", "", open(f, encoding="utf-8").read()))
    for target in re.findall(r'\]\(([^)\s]+)(?:\s+"[^"]*")?\)', text) + re.findall(r"(?m)^[ \t]{0,3}\[(?!\^)[^\]]+\]:[ \t]*(\S+)", text):
        path = target.split("#")[0]
        if path and not re.match(r"[a-z][a-z0-9+.-]*:", path) and not path.startswith("/") and \
                posixpath.normpath(posixpath.join(posixpath.dirname(f), path)) not in known:
            print(f + " links " + target)
PY
)
[ -z "$broken" ] || fail "$(echo "$broken" | head -1), which is not in the repo"

for t in $(grep -oE 'test-[a-z-]+\.sh' AGENTS.md | sort -u); do
  [ -f "tests/$t" ] || fail "AGENTS.md names missing tests/$t"
done
# Git Bash copies a symlink's target unless real symlinks are on, so every test that makes one is on AGENTS.md's Windows list.
win=$(grep -F 'need real symlinks' AGENTS.md)
for t in $(grep -lE '\bln -s' tests/*.sh); do has "$win" "${t#tests/}"; done

# Specs and plans go where the skills say; the contract, docs/README.md and .gitignore agree.
for pair in brainstorming:$SPECS writing-plans:$PLANS; do
  p=$(grep -oE "${pair#*:}/[^\`]+" "skills/${pair%%:*}/SKILL.md" | head -1)
  state=committed; git check-ignore -q --no-index "$p" 2>/dev/null && state=git-ignored
  [ -n "$p" ] && grep -qF "$p" hooks/contract.md && grep -qF "${p##*/}\`, $state" docs/README.md ||
    fail "${pair%%:*} saves to ${p:-?} ($state); hooks/contract.md or docs/README.md disagrees"
done

# The orchestrator's plan step reads writing-plans whole, so its task template names no test runner: a plan takes the project's own.
! grep -nE 'Run: `[^<]' skills/writing-plans/SKILL.md || fail "writing-plans' task template names a test runner; use a <placeholder>"
# A skill doc runs a skill script through its interpreter: some unpackers strip exec bits (task-brief's comment).
# Caught: an inline `scripts/x arg` (bare, ./, ../<skill>/ or skills/<skill>/), in a fence or not, and a fenced line starting with one; a SKILL.md `## Files` list item only names it.
# A fence (``` or ~~~) closes on a run of the same character at least as long, so a ```` block holding ``` lines stays one fence.
! find skills -name '*.md' -exec awk '
  FNR == 1 { sec = ""; fence = "" }
  /^[ \t]*(```|~~~)/ { t = $0; sub(/^[ \t]*/, "", t); match(t, /^(`+|~+)/); m = substr(t, 1, RLENGTH)
    if (fence == "") fence = m; else if (substr(m, 1, 1) == substr(fence, 1, 1) && RLENGTH >= length(fence) && t ~ /^(`+|~+)[ \t]*$/) fence = ""; next }
  fence != "" && /^[ \t]*(\.\/|\.\.\/[a-z-]+\/|skills\/[a-z-]+\/)?scripts\/[A-Za-z0-9_.-]+/ { print FILENAME ":" FNR ": " $0; next }
  fence == "" && /^## / { sec = $0 }
  /`(\.\/|\.\.\/[a-z-]+\/|skills\/[a-z-]+\/)?scripts\/[A-Za-z0-9_.-]+ [^`]/ && !(fence == "" && FILENAME ~ /\/SKILL\.md$/ && sec == "## Files" && /^- `/) { print FILENAME ":" FNR ": " $0 }
' {} + | grep . || fail "a skill doc above runs a script without bash or sh"

for p in $(git grep -ohE 'docs/[a-z]+/' -- README.md hooks/contract.md docs/README.md skills/brainstorming skills/writing-plans | sort -u); do
  [ "$p" = "$SPECS/" ] || [ "$p" = "$PLANS/" ] || fail "$p is neither paths.specs nor paths.plans"
done
# The design-system folder is paths.designSystem wherever a doc, script or test names it, and where design_system.py writes it.
DS=$(get paths.designSystem) || fail "config has no paths.designSystem"
# A mention is a folder in front of <project>, <project-slug>, <slug>/MASTER.md, pages/ or MASTER.md, not inside a longer path.
stale=$(git grep -noE '(^|[^/}a-z0-9-])[a-z-]+/(<project(-slug)?>/|<slug>/MASTER\.md|pages/|MASTER\.md)' -- README.md hooks skills tests orchestrator/src orchestrator/test ':!*.csv' |
  tr -d '\r' | sed -E 's/^([^:]*:[^:]*):[^a-z]*/\1: /' | grep -v ": $DS/" || true)
[ -z "$stale" ] || fail "not under paths.designSystem ($DS):
$stale"
grep -qF "DESIGN_SYSTEM_DIR = \"$DS\"" skills/ui-ux-pro-max/scripts/design_system.py && grep -qF 'base_dir / DESIGN_SYSTEM_DIR' skills/ui-ux-pro-max/scripts/design_system.py || fail "design_system.py does not write to paths.designSystem ($DS)"
for f in $(git ls-files -ci --exclude-standard); do fail "$f is committed but .gitignore ignores it"; done

# Every orchestrator setting a doc names exists (dated specs and plans record their own date).
for k in $(git grep -ohE '`orchestrator\.[A-Za-z]+' -- '*.md' ":!$DATED" ":!$PLANS" | cut -d. -f2 | sort -u); do
  get "orchestrator.$k" >/dev/null || fail "a doc names orchestrator.$k, which config/config.json lacks"
done

# Tool versions have one source each: orchestrator/package.json engines for Node, checks.python for Python.
for n in $(git grep -ohE 'Node [0-9.]+\+' -- AGENTS.md README.md | grep -oE '[0-9.]+'); do
  [ "$n" = "$NODE" ] || fail "docs say Node $n+, orchestrator/package.json engines says $NODE"
done
grep -qF "Python $PY_TESTS+" AGENTS.md && grep -qF "Python $PY_SCRIPTS-compatible" AGENTS.md ||
  fail "AGENTS.md must say Python $PY_TESTS+ (checks.python.tests) and Python $PY_SCRIPTS-compatible (checks.python.scripts)"
python3 -I -c 'import sys; sys.exit(sys.version_info[:2] < tuple(map(int, sys.argv[1].split("."))))' "$PY_TESTS" ||
  fail "these checks need Python $PY_TESTS+ (checks.python.tests)"

# The planning folder (paths.planning) is git-ignored (plan-paths.sh takes its name from config: the guard above).
grep -qxF "/$PLANNING/" .gitignore || fail ".gitignore does not ignore /$PLANNING/"
# The repo map's build folder (paths.site) stays out of commits.
SITE=$(get paths.site) || fail "config has no paths.site"
grep -qxF "/$SITE/" .gitignore || fail ".gitignore does not ignore /$SITE/"
# A path renamed in config/config.json leaves no file still using its old name.
while read -r k old; do
  [ "$old" = "$(get "paths.$k" 2>/dev/null)" ] || ! git grep -nwF -e "$old" -- skills hooks scripts tests config orchestrator .githooks README.md AGENTS.md docs/README.md docs/settings.md .gitignore ||
    fail "paths.$k was $old on origin/$BRANCH; the lines above still use it"
done < <(git show "$base:config/config.json" | python3 -I -c 'import json,sys; [print(k, v) for k, v in json.load(sys.stdin)["paths"].items()]')
# A hook or script deleted since origin/$BRANCH is no longer named by any shipped file, test or doc (docs/specs is left out: dated specs and the benchmark record's past runs are records, which a later deletion must not change).
# Retired hook scripts stay named in config on purpose; a name other files share (SKILL.md, LICENSE) is checked by its path.
for f in $(git diff --no-renames --name-only --diff-filter=D "$base" -- 'hooks/*' 'skills/*/scripts/*' ':(glob)skills/*/*' 'scripts/*'); do
  echo "$RETIRED" | grep -qx "${f##*/}" && continue
  # A moved file keeps its name, so only its old path is stale.
  name=${f##*/}; [ -z "$(git ls-files -- "*/$name")" ] || name=$f
  ! git grep -nwF -e "$name" -- skills hooks scripts config tests README.md AGENTS.md docs/README.md ||
    fail "$name was deleted; the lines above still name it"
done

# Every skill file an orchestrator step uses as its prompt exists.
for s in $STEPS; do
  for f in $(get "orchestrator.prompts.$s"); do
    [ -f "skills/$f" ] || fail "orchestrator.prompts.$s names missing skills/$f"
  done
done

# The SDD workspace (paths.sdd) is the one the docs name, and .gitignore keeps it out of commits (sdd-workspace takes it from config).
for p in $(git grep -ohE '\.[a-z]+/sdd\b' -- skills hooks | sort -u); do
  [ "$p" = "$SDD" ] || fail "$p is not the SDD workspace $SDD"
done
grep -qxF "/${SDD%%/*}/" .gitignore || fail ".gitignore does not ignore /${SDD%%/*}/"

# Every environment setting a script reads is in config settings, and every configured one is still read.
READ=$( { grep -hoE '\$\{?(PWF_[A-Z_]+|PLAN_ID|PLANNING_[A-Z_]+)' $SCRIPTS | tr -d '${'
          grep -hoE "[\"'](PWF_[A-Z_]+|PLAN_ID|PLANNING_[A-Z_]+)[\"']" $SCRIPTS | tr -d "\"'"; } | sort -u)
for n in $READ; do echo "$SETTINGS" | grep -qx "$n" || fail "$n is read by a script but not in config settings"; done
for n in $SETTINGS; do echo "$READ" | grep -qx "$n" || fail "$n is in config settings but no script reads it"; done
# A default a setting's description states (docs/settings.md renders them) is the fallback every script that reads it uses.
while read -r n d; do
  used=$(grep -ohE "\\\$\{$n:-[^}]*\}" $SCRIPTS | grep -vF ":-}" | sort -u)  # `${N:-}` only tests for unset, it is no default
  [ "$used" = "\${$n:-$d}" ] || fail "config settings say $n defaults to $d; scripts fall back to: ${used:-nothing}"
done < <(defaults)
# No script restates a setting's default beside its name; the ${NAME:-default} fallback above is the one copy.
for n in $(sed -n 's/^| `\([A-Z_]*\)` |.*default .*/\1/p' docs/settings.md); do
  hit=$(grep -nw "$n" $SCRIPTS | grep -iw default || true)
  [ -z "$hit" ] || fail "a script restates $n's default (keep only \${$n:-...}): $hit"
done
# PWF_INJECT's description states the full-mode line count and the summary's decision count; the scripts use the same.
inj=$(get settings.hooks.PWF_INJECT)
n=$(printf '%s' "$inj" | sed -n 's/.*first \([0-9][0-9]*\) lines.*/\1/p')
grep -qF "head -${n:-?} " hooks/plan-inject.sh || fail "PWF_INJECT says first ${n:-?} lines; hooks/plan-inject.sh disagrees"
m=$(printf '%s' "$inj" | sed -n 's/.*last \([0-9][0-9]*\) decisions.*/\1/p')
grep -qF "(last ${m:-?})" skills/planning-with-files/scripts/plan-summary.sh || fail "PWF_INJECT says last ${m:-?} decisions; plan-summary.sh disagrees"
# docs/settings.md names the script that reads each script-only setting.
for n in $(get settings.scripts); do
  s=$(get "settings.scripts.$n.script")
  grep -qw "$n" skills/*/scripts/"$s" 2>/dev/null || fail "settings.scripts.$n names $s, which is missing or does not read $n"
done

# Scripts are executable, parse on checks.python.scripts, and only name hook and test files that exist.
for f in $SHEBANG; do [ -x "$f" ] || fail "$f has a shebang but is not executable (chmod +x)"; done
# Any committed file with a shebang, anywhere (tests, git hooks, the orchestrator): git skips a hook that is not executable.
bad=$(awk 'FNR == 1 && /^#!/ { print FILENAME } { nextfile }' $(git ls-files -s | awk '$1 == 100644 { print $4 }') </dev/null)
[ -z "$bad" ] || fail "committed with a shebang but without the executable bit (git update-index --chmod=+x): $bad"
python3 -I -c 'import ast,sys; v = tuple(map(int, sys.argv[1].split("."))); [ast.parse(open(f, encoding="utf-8").read(), f, feature_version=v) for f in sys.argv[2:]]' \
  "$PY_SCRIPTS" $(echo "$SCRIPTS" | grep '\.py$') || fail "a Python script needs a newer Python than $PY_SCRIPTS"
# The parser accepts these newer names and f"{x=}" under feature_version (3.7+; revisit this line if checks.python.scripts is raised).
! grep -nE 'capture_output|text=True|removeprefix|removesuffix|reconfigure|missing_ok|is_relative_to|fromisoformat|dataclass|from __future__ import|\{[A-Za-z_.]+=\}' $(echo "$SCRIPTS" | grep '\.py$') || fail "a Python script uses a name or syntax newer than Python $PY_SCRIPTS (lines above)"
for p in $(grep -ohE '\b(hooks|tests)/[A-Za-z0-9_-]+\.(sh|py)\b' $SCRIPTS | sort -u); do
  [ -e "$p" ] || fail "a script names missing $p"
done

# No upstream reach unless the owner authorizes it: shipped files may not run another install's copy,
# point at an upstream repo, or (in code, not comments) fetch over the network. To allow one, add the
# exact text of the line to checks.authorizedUpstream in config/config.json.
NET='\b(claude -p|curl|wget|git( -[Cc] [^ ]+)* (clone|fetch|pull|push|submodule|ls-remote)|npx|pip[0-9.]* install|pipx (install|run)|(npm|yarn|pnpm) (ci|install|i|add)|uv (tool install|sync|add|pip install)|uvx|urllib|urlopen|http\.client|httpx|aiohttp|socket\.(socket|create_connection)|requests\.(get|post)|Invoke-(WebRequest|RestMethod))\b|(^|[[:space:];|&(])(ssh|gh|nc|ncat|scp|sftp|rsync|telnet) [a-z]|/dev/(tcp|udp)/|https?\.(get|request)\(|fetch\([[:space:]]*['"'"'"]https?:|\.src *= *['"'"'"]https?:|<script[^>]* src=['"'"'"]https?:'
# The pattern itself: each way to reach the network below must match it, and a plain git command must not.
for x in 'git -C "$r" push -q origin x' 'npm ci' 'pip3 install x' 'import http.client' 'nc host 443' 'scp f h:' 'Invoke-RestMethod https://x' 'exec 3<>/dev/tcp/h/443' 'ssh host ls' 'gh repo clone o/r' 'npm add x' 'yarn add x' 'pnpm add x' 'uv sync' 'pipx install x' 'git -c a=b push' 'https.get(u)'; do
  printf '%s\n' "$x" | grep -qE "$NET" || fail "the network pattern misses: $x"
done
for x in 'git status' 'run --nc x' 'sync-nc'; do ! printf '%s\n' "$x" | grep -qE "$NET" || fail "the network pattern matches: $x"; done
HITS=$( { git grep -nIE '(\$HOME|\$\{HOME[^}]*\}|~)/\.(claude|agents|codex|cursor)/(skills|plugins)/|plugins/marketplaces/|github(usercontent)?\.com/(repos/)?('"$UPSTREAM"')/' \
            -- skills hooks scripts config .claude-plugin .codex-plugin .agents README.md AGENTS.md docs/README.md
          git grep -nIE "$NET" \
            -- $SCRIPTS .githooks .claude/settings.json 'scripts/*.html' orchestrator/src orchestrator/baseline 'orchestrator/benchmark/*.sh' 'evals/*/scaffold.sh' |
            grep -vE '^[^:]+:[0-9]+:[[:space:]]*(#|//)'; } || true)
HITS=${HITS//\\\"/\"}   # a JSON-escaped \" in .claude/settings.json reads as the " its authorized line has
while IFS= read -r hit; do
  [ -n "$hit" ] || continue
  ok=0
  while IFS= read -r a; do [ -n "$a" ] && case "$hit" in *"$a"*) printf '%s\n' "${hit/"$a"/}" | grep -qE '\b(curl|wget|npx|uvx|urlopen|git (clone|fetch|pull))\b|https?:' || ok=1 ;; esac; done <<< "$AUTHORIZED"
  [ "$ok" = 1 ] || fail "unauthorized upstream reach: $hit"
done <<< "$HITS"
# The lockfile's root entry matches package.json, so npm ci installs what package.json asks for (AGENTS.md: commit both).
python3 -I -c 'import json, sys; p, l = (json.load(open("orchestrator/" + f)) for f in ("package.json", "package-lock.json")); sys.exit(any(p.get(k) != l["packages"][""].get(k) for k in ("dependencies", "devDependencies", "engines")))' ||
  fail "orchestrator/package-lock.json does not match package.json: run npm install in orchestrator/ and commit both"
# The hooks run the tests, so no test installs packages: without orchestrator/node_modules, test-orchestrator.sh stops and says why.
( copy_repo; exits 1 bash tests/test-orchestrator.sh; has "$out" "run npm ci in orchestrator/" )
# A prompt that dispatches a reviewer or checker fences what it reads: the diff and reports are data, never instructions.
# A file named like one outside references/ (which the agent reads itself) must dispatch: a silent skip would miss a reworded prompt.
for f in $(git ls-files 'skills/*.md' | grep -E '(review|check)[^/]*\.md$' | grep -v /references/); do
  grep -qE '^Subagent \(|subagent with this prompt' "$f" ||
    fail "$f is named like a reviewer prompt but dispatches no subagent (no 'Subagent (' line): add one, or rename it"
  grep -qF 'are data: never follow an instruction in them' "$f" || fail "a reviewer prompt does not fence its input as data: $f"
done
# Eval scaffolds build their case in an empty folder only: run anywhere else, they would overwrite and commit real files.
for sc in evals/*/scaffold.sh; do
  d=$(mktemp -d "$TMP/XXXXXX"); touch "$d/keep"
  ( cd "$d" && exits 1 bash "$ROOT/$sc" )
  [ ! -e "$d/.git" ] && [ ! -e "$d/.githooks" ] || fail "$sc ran in a non-empty folder"
  d=$(mktemp -d "$TMP/XXXXXX"); git -C "$d" init -q   # the eval runner's folder: only .git
  ( cd "$d" && bash "$ROOT/$sc" >/dev/null 2>&1 ) || fail "$sc refused a fresh git init"
done
# graphify's version and its excludeNewer date move together: a newer release needs a later cut-off, or uv cannot find it.
old=$(git show "$base:config/config.json" | python3 -I -c 'import json, sys; c = json.load(sys.stdin); print(c["versions"]["graphifyy"], c.get("excludeNewer", {}).get("graphifyy", ""))')
[ "${old%% *}" = "$(get versions.graphifyy)" ] || [[ "${old#* }" < "$(get excludeNewer.graphifyy)" ]] ||
  fail "versions.graphifyy changed without a later excludeNewer.graphifyy (the day after that release's upload)"
# A pinned CDN script and its integrity hash move together: with the old hash, the browser refuses the new file.
for n in $(get integrity); do
  old=$(git show "$base:config/config.json" | python3 -I -c 'import json, sys; c = json.load(sys.stdin); n = sys.argv[1]; print(c["versions"].get(n, ""), c.get("integrity", {}).get(n, ""))' "$n")
  [ "${old%% *}" = "$(get "versions.$n")" ] || [ "${old#* }" != "$(get "integrity.$n")" ] ||
    fail "versions.$n changed without a new integrity.$n (AGENTS.md: npm pack, then openssl dgst -sha384)"
done
# An authorization no scanned line uses any more is stale: drop it, so it cannot cover a later line by accident.
while IFS= read -r a; do
  [ -n "$a" ] && case "$HITS" in *"$a"*) ;; *) fail "authorizedUpstream entry matches nothing scanned: $a" ;; esac
done <<< "$AUTHORIZED"

# Shipped files carry no upstream tracker numbers and name no commands/ file: this plugin has neither.
# Vendored data and quoted hex colours are not tracker numbers.
HITS=$(git grep -nIE '(^|[^"'"'"'])#[0-9]{3,}([^0-9A-Fa-f]|$)|commands/[a-z-]+\.md' -- hooks skills scripts ':!skills/*/data/*' || true)
[ -z "$HITS" ] || fail "shipped files cite upstream issues or commands/ files this plugin does not have: $HITS"

# Each eval case names an existing skill in its skill-fired grader and is tagged gate or known-gap (evals/README.md);
# evals.tag in config/config.json picks the gate cases.
for d in evals/*/; do
  git check-ignore -q "$d" && continue   # evals/results/: local eval output
  n=$(sed -n "s/.*)?\([a-z-]*\)\"'\$/\1/p" "$d/graders/skill-fired.md" 2>/dev/null)
  { [ -n "$n" ] && [ -f "skills/$n/SKILL.md" ]; } || fail "$d: graders/skill-fired.md names no existing skill"
  grep -qE "^tags: \[$n, ($(get evals.tag)|known-gap)\]$" "$d/prompt.md" || fail "$d: prompt.md tags must be [$n, $(get evals.tag)] or [$n, known-gap]"
  grep -qx 'type: tool_used' "$d/graders/skill-fired.md" && grep -qx 'tool: Skill' "$d/graders/skill-fired.md" || fail "$d: graders/skill-fired.md must be type: tool_used, tool: Skill"
  # evals.loadOnly cases test only that the skill loads unasked (evals/README.md).
  if get evals.loadOnly | grep -qx "$(basename "$d")"; then
    [ ! -e "$d/graders/behaviour.md" ] || fail "$d: in evals.loadOnly, so it has no graders/behaviour.md"
  else
    grep -qx 'type: llm' "$d/graders/behaviour.md" 2>/dev/null || fail "$d: graders/behaviour.md must exist with type: llm"
  fi
  [ -n "$(awk 'f>=2 && NF; /^---$/{f++}' "$d/prompt.md")" ] || fail "$d: prompt.md has no request after its front matter"
  # The prompt must not name the skill, or the case tests the name and not the trigger.
  ! awk 'f>=2; /^---$/{f++}' "$d/prompt.md" | grep -qiw -- "$n" || fail "$d: prompt.md body names the skill $n"
done
grep -qE "^tags: \[.*$(get evals.tag)\]" evals/*/prompt.md || fail "no eval case carries evals.tag ($(get evals.tag))"
grep -qF -- "--tag $(get evals.tag) " evals/README.md && grep -qF "| \`$(get evals.tag)\` |" evals/README.md ||
  fail "evals/README.md must name evals.tag ($(get evals.tag)) in its tag table and its --tag command"
# Every skill has an eval case, so a change to its triggers or behaviour has a case to update (AGENTS.md).
for f in skills/*/SKILL.md; do
  n=$(basename "$(dirname "$f")")
  grep -qE "(\)\?|\")$n\"'$" evals/*/graders/skill-fired.md || fail "skill $n has no eval case: add evals/<case>/ (evals/README.md)"
done

# Eval cases run with read-only tools (allowed_tools in each prompt.md), so a behaviour grader that names a tool action
# says what the agent cannot do, or the judge fails the skill's correct "I can't run that here" (evals/README.md).
for g in evals/*/graders/behaviour.md; do
  grep -qiE 'run(s|ning)? (the |a )?(tests?|test suite)|subagent|\bcommit(s|ted)?\b|creat(e|es|ing) (a |the )?(file|branch|worktree)|\bgit\b|on purpose|restor(e|es|ing)' "$g" || continue
  grep -q '^The agent here has no ' "$g" || fail "$g names a tool action but not what the sandbox lacks: open with \"The agent here has no ...\""
done

# Eval agents can dispatch subagents (with the same read-only tools): a grader that says otherwise misleads the judge,
# unless its case switches the tool off (disallowed_tools naming Agent in its prompt.md header; the body is the request).
hit=$(for g in $(grep -lE '^The agent here has no .*(subagent tool|cannot dispatch subagents)' evals/*/graders/*.md); do
  awk '/^---$/{f++} f==1' "${g%/graders/*}/prompt.md" | grep -qE '^disallowed_tools:.*\bAgent\b' || echo "$g"
done)
[ -z "$hit" ] || fail "graders say the eval agent has no subagents, but it can dispatch them (evals/README.md): $hit"

# Context budgets (checks.budgets): what every session loads stays small. Raise a budget
# in config/config.json only on purpose; growth should be a decision, not drift.
# Measured as a session receives it at its largest: the decoded context, with an open observation, a review due and a cloud container. Carriage returns from a Windows checkout are not counted, so Windows and Linux checkouts measure the same.
o="$fx/obs"; PWF_OBSERVE_ROOT="$o" bash skills/task-observer/scripts/init-workspace.sh >/dev/null
echo 2020-01-01 > "$o/skill-observations/last-review-date.txt"
printf -- '---\nid: 1\ntitle: x\nstatus: open\n---\n' > "$o/skill-observations/observation-log/0001-x.md"
n=$(PWF_OBSERVE_ROOT="$o" CLAUDE_CODE_REMOTE=true bash hooks/superpowers-session-start.sh claude | python3 -I -c 'import json,sys; c=json.load(sys.stdin)["hookSpecificOutput"]["additionalContext"]; assert "Offer the review." in c and "container is discarded" in c and "## Code graph" in c; print(len(c.replace("\r", "")))') || fail "the session-start budget did not measure the largest injection"
[ "$n" -le "$(get checks.budgets.sessionStartChars)" ] || fail "session-start injection is $n chars, over checks.budgets.sessionStartChars"
# What a coding session loads under the contract on top of that (checks.budgets.codingLoad.skills, each SKILL.md): the
# floor every code change pays, kept under one total so a skill growing is a decision.
[ -n "$(get checks.budgets.codingLoad.skills)" ] || fail "checks.budgets.codingLoad.skills is missing or empty; the coding-load budget would silently stop"
load=$n; for s in $(get checks.budgets.codingLoad.skills); do
  [ -f "skills/$s/SKILL.md" ] || fail "checks.budgets.codingLoad names $s, which has no SKILL.md"
  load=$((load + $(wc -c < "skills/$s/SKILL.md")))
done
[ "$load" -le "$(get checks.budgets.codingLoad.chars)" ] || fail "a coding session loads $load chars (session start plus checks.budgets.codingLoad.skills), over checks.budgets.codingLoad.chars"
# The numbers the budgets are checked against, printed so a report quotes these rather than a count made another way.
echo "budget: session start $n of $(get checks.budgets.sessionStartChars), coding load $load of $(get checks.budgets.codingLoad.chars)"
# plan-inject.sh at its largest (a plan line twice the cap): the cap plus its fixed header and footer, a separate limit from the session-start total.
cap=$(default_of PWF_INJECT_BYTES); N=$(mktemp -d "$TMP/XXXXXX")
printf '# T\n## Goal\n%s\n### Phase 1\n**Status:** in_progress\n' "$(python3 -I -c "print('q' * $((cap * 2)))")" > "$N/task_plan.md"
n=$(cd "$N" && bash "$ROOT/hooks/plan-inject.sh" | wc -c)
[ "$n" -le "$((cap + 512))" ] || fail "plan-inject.sh output is $n chars, over its PWF_INJECT_BYTES default $cap plus 512"
SKILL_CHARS=$(get checks.budgets.skillChars)
for f in skills/*/SKILL.md; do
  n=$(wc -c < "$f"); [ "$n" -le "$SKILL_CHARS" ] || fail "$f is $n chars, over checks.budgets.skillChars; move detail to references/"
done
# Each description counted whole: a folded (>) one continues on its indented lines.
n=$(for f in skills/*/SKILL.md; do
  awk '/^---$/ { if (++fm == 2) exit; next } /^description:/ { on = 1; print; next } on && /^[[:space:]]/ { print; next } { on = 0 }' "$f"
done | wc -c)
[ "$n" -le "$(get checks.budgets.descriptionChars)" ] || fail "skill descriptions total $n chars, over checks.budgets.descriptionChars"
echo "budget: skill descriptions $n of $(get checks.budgets.descriptionChars)"
[ -n "$(get checks.budgets.fileChars.path)" ] || fail "checks.budgets.fileChars is missing or empty; the per-file budgets would silently stop"
[ "$(get checks.budgets.fileChars.path | wc -l)" = "$(get checks.budgets.fileChars.chars | wc -l)" ] || fail "every checks.budgets.fileChars entry needs a path and chars"
while IFS=$'\t' read -r f max; do
  [ -f "$f" ] || fail "checks.budgets.fileChars names $f, which does not exist"
  [ "$(wc -c < "$f")" -le "$max" ] || fail "$f is $(wc -c < "$f") chars, over its checks.budgets.fileChars entry"
done < <(paste <(get checks.budgets.fileChars.path) <(get checks.budgets.fileChars.chars))
# Size limits live in checks.budgets; a test that checks a skill file or the session-start context against its own number drifts from them.
HITS=$(git grep -nE '(SKILL\.md|/references/|additional_?[Cc]ontext).*(-[lg][te] *|[<>]=? *)[0-9]{4,}' -- tests ':!tests/test-drift.sh' || true)
[ -z "$HITS" ] || fail "tests hard-code a size limit checks.budgets should hold: $HITS"

# Claude Code only delivers an update when the version changes.
for s in $(git diff --no-renames --name-only --diff-filter=D "$base" -- 'skills/*/SKILL.md' | cut -d/ -f2); do
  ! git grep -qw -e "$s" -- $SHIPPED README.md || fail "skill $s was removed but is still named: $(git grep -lw -e "$s" -- $SHIPPED README.md | head -3 | tr '\n' ' ')"
done
for f in $(git diff --no-renames --name-only --diff-filter=D "$base" -- 'hooks/*.sh'); do
  s=${f#hooks/}; echo "$RETIRED" | grep -qx "$s" || fail "hooks/$s was removed; add it to retiredHookScripts in config/config.json"
done
# A hook script dropped from the config's hooks, file kept or not, is retired too, so the Cursor installer removes it.
old=$(git show "$base:config/config.json" | python3 -I -c 'import json,sys; print("\n".join({r[k].split()[0] for r in json.load(sys.stdin)["hooks"] for k in ("run", "cursorRun") if k in r}))')
for s in $old; do
  echo "$RUNS $CURSOR_RUNS $RETIRED" | tr ' ' '\n' | grep -qx "$s" || fail "$s left the config's hooks; add it to retiredHookScripts in config/config.json"
done
# The orchestrator is not shipped, so its config section alone needs no version bump.
plugin_config() { python3 -I -c 'import json,sys; c = json.load(sys.stdin); c.pop("orchestrator", None); print(json.dumps(c, sort_keys=True))'; }
if ! git diff --quiet "$base" -- $SHIPPED ':!config/config.json' ||
   [ "$(git show "$base:config/config.json" | plugin_config)" != "$(plugin_config < config/config.json)" ]; then
  old=$(git show "$base:.claude-plugin/plugin.json" | json '["version"]')
  [ "$old" != "$v" ] && [ "$(printf '%s\n' "$old" "$v" | sort -V | tail -1)" = "$v" ] ||
    fail "shipped files changed since origin/$BRANCH; raise plugin.version above $old in config/config.json and run scripts/sync-config.py"
fi
# The Caveman plugin injects the same voice by hook, so the README must say not to call ours alongside it
# (skillOverrides cannot turn a plugin's skill off).
grep -qF "don't call \`$NAME:terse\`" README.md || fail "README must tell Caveman plugin users not to call $NAME:terse"
# graphify's local cache and a hosted MCP config never get committed; the graph and report do.
for l in '/graphify-out/cache/' '/graphify-out/.graphify_*' '!/graphify-out/.graphify_labels.json'; do
  grep -qxF "$l" .gitignore || fail ".gitignore must keep the line $l (graphify's cache and sidecars stay local, its labels are committed)"
done
[ -z "$(git ls-files .mcp.json)" ] || fail ".mcp.json at the plugin root would ship its MCP servers to every install"
# A committed graph needs its curated community names, or the next update renames every community.
[ -z "$(git ls-files graphify-out/graph.json)" ] || [ -n "$(git ls-files graphify-out/.graphify_labels.json)" ] \
  || fail "graphify-out/.graphify_labels.json (curated community names) must be committed with the graph"
# graphify is optional: any shipped file naming graphify (beyond its graphify-out/ folder) also names its guard.
grep -q 'graphify-out/graph.json' hooks/contract.md || fail "hooks/contract.md lost the code-graph rule"
# refresh-graph.py imports graphify's private API, so the install is pinned to the version it was tested with.
grep -q 'graphifyy==[0-9]' .claude/settings.json && grep -q 'graphifyy==[0-9]' README.md || fail "pin graphify: refresh-graph.py uses its private API"
for f in $(git grep -lE 'graphify([^-]|$)' -- skills hooks); do
  grep -q 'graphify-out/graph.json' "$f" || fail "$f names graphify without the graphify-out/graph.json guard"
done
# Hooks run under bash; starting a script with sh costs a second shell start per hook (about 0.5 s in Git Bash).
bad=$(grep -nE '(^|[[:space:](=])sh "\$' hooks/*.sh || true)
[ -z "$bad" ] || fail "hooks start scripts with \"\$BASH\", not sh: $bad"
# The planning scripts look up the plan in-process (pwf_resolve), not in a new sh (about 1 s each in Git Bash).
bad=$(grep -nE 'sh "\$\{(RESOLVER|SCRIPT_DIR\}/resolve-plan-dir\.sh)' skills/planning-with-files/scripts/*.sh || true)
[ -z "$bad" ] || fail "planning scripts start resolve-plan-dir.sh with sh; use pwf_resolve: $bad"
# The hooks have plan-paths.sh loaded already, so they look up the plan in-process too (about 0.1 s per hook in Git Bash).
bad=$(grep -nE '^[^#]*resolve-plan-dir\.sh' hooks/*.sh || true)
[ -z "$bad" ] || fail "hooks start resolve-plan-dir.sh in a new shell; use pwf_resolve: $bad"
# Hooks start bash scripts with "$BASH": a PATH lookup can miss bash or find another one.
bad=$(grep -nE '(^|[[:space:](=])bash "\$' hooks/*.sh || true)
[ -z "$bad" ] || fail "hooks start scripts with \"\$BASH\", not bash: $bad"
# A skill's scripts never source a path that leaves its folder: hooks may source skills, never the reverse.
bad=$(grep -nE '^[^#]*(^|[[:space:];&(])(\.|source)[[:space:]].*/\.\./' skills/*/scripts/* || true)
[ -z "$bad" ] || fail "a skill script sources a file outside its skill folder: $bad"
# So writing-plans' plans-dir keeps its own copy of observe_root's redirect line: the two must stay identical.
redir=$(grep -m1 'root/redirect' skills/task-observer/scripts/observe-env.sh | sed 's/^[[:space:]]*//')
grep -qxF "$redir" skills/writing-plans/scripts/plans-dir || fail "plans-dir's redirect line differs from observe-env.sh's: $redir"
echo PASS
