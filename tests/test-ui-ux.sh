#!/usr/bin/env bash
# The vendored ui-ux-pro-max skill searches its local data and persists a design system.
. "$(dirname "$0")/lib.bash"
export PYTHONDONTWRITEBYTECODE=1  # keep __pycache__ out of the shipped skill folder
T=$TMP; S="$ROOT/skills/ui-ux-pro-max/scripts/search.py"; DS=$(get paths.designSystem); NAME=$(get plugin.name)

(cd "$T" && python3 "$S" "modal focus" --domain ux -n 1) | grep -qF '**Source:** ux-guidelines.csv' || fail "domain search finds no ux-guidelines.csv result"
[ "$(cd "$T" && python3 "$S" "modal focus" --domain ux -n 1 --json | json '["file"]')" = ux-guidelines.csv ] || fail "a domain search with --json prints no JSON result"
# Every data file the scripts name ships, and a stack search reads one.
for f in $(grep -ohE '"[A-Za-z/-]+\.csv"' skills/ui-ux-pro-max/scripts/*.py | tr -d '"' | sort -u); do
  [ -s "skills/ui-ux-pro-max/data/$f" ] || fail "data/$f is named in the scripts but missing or empty"
done
(cd "$T" && python3 "$S" "hooks" --stack react -n 1) | grep -q 'Found:\*\* [1-9]' || fail "--stack react finds no result"
# Every column a data file carries, but its row number, is named by a script: one no script names is dead data that drifts unseen.
# shortcut: a name any script uses passes for every file, so a dead column named like another file's live one is missed; compare each file with its own columns in core.py if one ever is.
python3 -I - <<'PY' || fail "a data column no script names (above): drop it from the file"
import csv, glob
code = "".join(open(f, encoding="utf-8").read() for f in glob.glob("skills/ui-ux-pro-max/scripts/*.py"))
dead = ["%s: %s" % (f, c) for f in sorted(glob.glob("skills/ui-ux-pro-max/data/**/*.csv", recursive=True))
        for c in next(csv.reader(open(f, encoding="utf-8", newline=""))) if c != "No" and '"%s"' % c not in code]
if dead: raise SystemExit("\n".join(dead))
PY
# Cells hold real data: none is itself a CSV-quoted field (quotes escaped twice); a deprecated style keeps only its name and redirect, since search never shows the rest.
python3 -I - <<'PY' || fail "a bad data cell (above)"
import csv, glob, re
keep = {"No", "Style Category", "Style ID", "Aliases", "Status", "Parent Style ID", "Replacement Domain", "Replacement ID"}
bad = []
for f in sorted(glob.glob("skills/ui-ux-pro-max/data/**/*.csv", recursive=True)):
    for n, row in enumerate(csv.DictReader(open(f, encoding="utf-8", newline="")), 2):
        bad += ["%s:%d %s" % (f, n, k) for k, v in row.items() if '""' in v and re.fullmatch(r'\s*"(?:[^"]|"")*"\s*', v)]
        if f.endswith("/styles.csv") and row["Status"] == "deprecated":
            bad += ["%s:%d %s is never shown" % (f, n, k) for k, v in row.items() if v and k not in keep]
if bad: raise SystemExit("\n".join(bad))
PY
# SKILL.md's data counts match the data: a re-sync changes the rows, not the sentence.
python3 -I - <<'PY' || fail "a SKILL.md data count (above) differs from the data"
import csv, glob, re
d = "skills/ui-ux-pro-max/"
rows = lambda f: list(csv.DictReader(open(d + "data/" + f, encoding="utf-8", newline="")))
styles = [r["Status"] for r in rows("styles.csv")]
want = {"searchable styles": len(styles) - styles.count("deprecated"), "active": styles.count("active"),
        "product palettes": len(rows("colors.csv")), "font pairings": len(rows("typography.csv")),
        "UX guidelines": len(rows("ux-guidelines.csv")), "curated icons": len(rows("icons.csv")),
        "GSAP presets": len(rows("motion.csv")), "chart types": len(rows("charts.csv")),
        "technology stacks": len(glob.glob(d + "data/stacks/*.csv"))}
text = open(d + "SKILL.md", encoding="utf-8").read()
bad = ["%s: SKILL.md says %s, the data has %d" % (k, m.group(1) if m else "nothing", n)
       for k, n in want.items() for m in [re.search(r"(\d+) %s" % re.escape(k), text)] if not m or int(m.group(1)) != n]
if bad: raise SystemExit("\n".join(bad))
PY
# A one-word "legacy" query reaches a stack's legacy rows by exact match: a legacy row a search never ranks is still live data.
has "$(cd "$T" && python3 "$S" legacy --stack nextjs --json)" "Treat middleware.ts"
# A versioned stack query for a version the data has no legacy rows for falls back to the current rows.
out=$(cd "$T" && python3 "$S" "react 18 useEffect cleanup" --stack react --json)
has "$(printf '%s' "$out" | json '["results"][0]["Guideline"]')" "Clean up effects"
out=$(cd "$T" && python3 "$S" "angular 17 signals forms" --stack angular --json)
[ "$(printf '%s' "$out" | json '["count"]')" -gt 0 ] || fail "'angular 17 signals forms' found nothing"
has "$out" "Use signals for state"
# Every command a doc gives runs with -B, so following it leaves no __pycache__ in the skill folder.
! grep -rnE '(python3?|py -3) +[^- ]' skills/ui-ux-pro-max --include='*.md' || fail "a doc above runs a script without -B"
PYTHONIOENCODING=cp1252 python3 "$S" "saas dashboard" --design-system -p Demo >/dev/null 2>&1 || fail "a cp1252 stdout (Windows) broke the box-drawing output"

(cd / && python3 "$S" "saas dashboard" --design-system --persist -p "Demo App" --output-dir "$T/my proj" >/dev/null) || fail "persist run from / with a space in --output-dir"
M="$T/my proj/$DS/demo-app/MASTER.md"
[ -s "$M" ] || fail "MASTER.md not written at $DS/demo-app/"
before=$(cksum < "$M")
(cd / && python3 "$S" "fintech" --design-system --persist -p "Demo App" --output-dir "$T/my proj" >/dev/null) || fail "second persist run"
[ "$(cksum < "$M")" = "$before" ] || fail "second persist changed MASTER.md"

# An option the chosen mode never reads is refused (exit 2) and names the flag it lacks, not silently ignored.
refused() { # <flag the run lacks> <search.py args>
  want=$1; shift; exits 2 sh -c 'cd "$1" && shift && exec python3 "$@"' _ "$T" "$S" modal "$@"
  has "$out" "without $want"
}
refused --design-system --domain ux --persist -p Demo
refused --design-system --domain ux --variance 8
refused --persist --design-system --page home
refused --design-system --format markdown
# --design-system reads neither --domain nor -n: refused, not ignored.
for o in "--domain ux" "-n 5"; do exits 2 python3 "$S" modal --design-system $o; has "$out" "can't be used with --design-system"; done

# Persist stays inside --output-dir, keeps non-Latin names apart, and --force is the only way to overwrite.
O="$T/out"; ds() { (cd "$T" && python3 "$S" "saas dashboard" --design-system --persist --output-dir "$O" "$@" >/dev/null); }
ds -p "../../x" || fail "persist with -p ../../x"
[ -s "$O/$DS/x/MASTER.md" ] && [ ! -e "$T/x" ] && [ ! -e "$O/x" ] || fail "-p ../../x did not land at $O/$DS/x"
ds -p 设计; ds -p ゲーム
[ "$(ls "$O/$DS" | wc -l)" -eq 3 ] || fail "two non-Latin project names shared a folder: $(ls "$O/$DS")"
echo EDITED >> "$O/$DS/x/MASTER.md"
ds -p x; grep -q EDITED "$O/$DS/x/MASTER.md" || fail "a persist without --force overwrote MASTER.md"
ds -p x --force; ! grep -q EDITED "$O/$DS/x/MASTER.md" || fail "--force did not overwrite MASTER.md"
# A page file gets its own page type, and both files name the real paths.
ds -p Acme --page pricing
P="$O/$DS/acme/pages/pricing.md"
grep -q 'Pricing / Plans' "$P" && ! grep -q 'Dashboard / Data View' "$P" || fail "the pricing page got the product's page type: $(grep -i 'page type' "$P")"
grep -qF "$DS/acme/pages/" "$O/$DS/acme/MASTER.md" || fail "MASTER.md names a pages folder that does not exist"
grep -qF "$DS/acme/MASTER.md" "$P" || fail "the page file names a MASTER.md that does not exist"
# --force on a page run overwrites only the page: MASTER.md keeps a team's edits.
echo TEAMEDIT >> "$O/$DS/acme/MASTER.md"; ds -p Acme --page pricing --force
grep -q TEAMEDIT "$O/$DS/acme/MASTER.md" || fail "--page --force overwrote MASTER.md"
# A page file that already exists is named when a run writes only MASTER.md around it.
rm "$O/$DS/acme/MASTER.md"; out=$(cd "$T" && python3 "$S" "saas dashboard" --design-system --persist --output-dir "$O" -p Acme --page pricing)
has "$out" "pricing.md already exists"
# Garbled data (a short row, a Decision_Rules value that is not JSON) is skipped with a warning, never a traceback.
C="$T/uicopy"; cp -R "$ROOT/skills/ui-ux-pro-max" "$C"
echo 'garbage,row' >> "$C/data/styles.csv"; echo x >> "$C/data/products.csv"
python3 -I - "$C/data/ui-reasoning.csv" <<'PY'
import csv, sys
rows = list(csv.DictReader(open(sys.argv[1], encoding="utf-8")))
w = csv.DictWriter(open(sys.argv[1], "w", encoding="utf-8", newline=""), fieldnames=list(rows[0]))
w.writeheader()
for r in rows:
    r["Decision_Rules"] = "{bad"
    w.writerow(r)
PY
exits 0 python3 "$C/scripts/search.py" "saas dashboard" --design-system
case $out in *Traceback*) fail "garbled data broke --design-system: $out" ;; esac
has "$out" "Decision_Rules"
exits 0 python3 "$C/scripts/search.py" "modal focus" --domain ux
case $out in *Traceback*) fail "garbled data broke a domain search: $out" ;; esac
# A long name still fits the file system, and a save that cannot happen is one error line, not a traceback.
long=$(printf 'n%.0s' $(seq 300)); ds -p "$long" --page "$long" || fail "a 300-character -p and --page did not persist"
exits 1 python3 "$S" "saas" --design-system --persist -p x --output-dir "$M"
case $out in *Traceback*) fail "an --output-dir that is a file gave a traceback: $out" ;; esac
has "$out" "could not save"
# A long project name is cut to fit, so the ASCII box keeps its right edge.
python3 "$S" "saas" --design-system -p "$long" | python3 -c 'import sys; w = {len(l.rstrip("\n")) for l in sys.stdin if l[:1] in "║│"}; sys.exit(len(w) != 1)' || fail "a long -p broke the ASCII box's right edge"
# Wide (CJK) text is padded by the columns it fills, so the box keeps its edge, and a bad hex in a true-color terminal is no swatch, not a crash.
python3 "$S" "日本語 ダッシュボード" --design-system -p "$(printf '日本語%.0s' $(seq 30))" | python3 -c 'import sys, unicodedata as u; w = {sum(2 if u.east_asian_width(c) in "WF" else 1 for c in l.rstrip("\n")) for l in sys.stdin if l[:1] in "║│"}; sys.exit(len(w) != 1)' || fail "CJK text broke the ASCII box's right edge"
[ "$(cd "${S%/*}" && COLORTERM=truecolor python3 -I -B -c 'import sys; sys.path.insert(0, "."); from design_system import hex_to_ansi; print(repr(hex_to_ansi("#ZZZZZZ")))' 2>&1)" = "''" ] || fail "a bad hex crashed the true-color swatch"

# --variance keeps the product's own style (the mid tier once emptied it), and every Decision_Rules value parses.
dsj() { (cd "$T" && python3 "$S" "$@" --design-system --json); }
# Product search leaves style choices to the design system (they gave two answers for one product), and a mode word does not pick the category.
! (cd "$T" && python3 "$S" "fintech crypto" --domain product) | grep -q Glassmorphism || fail "product search recommends a style the design system overrides"
[ "$(dsj "saas dashboard dark mode" | json '["design_system"]["category"]')" != "Cybersecurity Platform" ] || fail "a mode word changed the product category"
plain=$(dsj "kids education game" | json '["design_system"]["style"]["name"]')
has "$(dsj "kids education game" --variance 5 | json '["design_system"]["style"]["name"]')" "$plain"
[ -n "$(dsj "kids education game" --variance 5 | json '["design_system"]["style"]["keywords"]')" ] || fail "--variance 5 left the style without keywords"
python3 -I -B - "$ROOT/skills/ui-ux-pro-max/scripts" <<'PY' || fail "a Decision_Rules value does not parse"
import csv, sys
sys.path.insert(0, sys.argv[1])
from reasoning_contract import parse_decision_rules
for r in csv.DictReader(open(sys.argv[1] + "/../data/ui-reasoning.csv", encoding="utf-8")):
    parse_decision_rules(r["Decision_Rules"])
PY

light() { python3 -I -c 'import sys;c=sys.argv[1].lstrip("#");f=lambda v:(v/255/12.92) if v/255<=.03928 else ((v/255+.055)/1.055)**2.4;r,g,b=[f(int(c[i:i+2],16)) for i in (0,2,4)];sys.exit(0 if .2126*r+.7152*g+.0722*b>.18 else 1)' "$1"; }
dark() { [[ $1 =~ ^#[0-9A-Fa-f]{6}$ ]] && ! light "$1"; }   # a missing or malformed colour is neither
# A bare "dark" asks for a dark theme, "dark patterns" does not.
d=$(dsj "saas dashboard dark")
dark "$(echo "$d" | json '["design_system"]["colors"]["background"]')" || fail "'saas dashboard dark' kept a light background"
lacks "$d" "Dark mode by default"
bg=$(dsj "ecommerce without dark patterns" | json '["design_system"]["colors"]["background"]')
light "$bg" || fail "'dark patterns' switched to a dark background ($bg)"
# "without dark mode" asks for light even where the product defaults to dark, and an explicit light mode gets light surfaces and a style that suits them.
for q in "saas dashboard without dark mode" "fintech app light mode" "admin dashboard without dark mode" "admin dashboard, dark mode not needed" "saas dashboard doesn't need dark mode" "light theme with dark mode toggle" "light theme with toggle for dark mode" "saas dashboard, light/dark mode toggle" "light theme with dark mode switcher" "best app ever without dark mode" "saas dashboard with a toggle between light and dark mode" "music streaming app, light and dark mode with a toggle" "music streaming app, light theme that switches to dark mode at night" "music streaming app, never, ever use dark mode"; do
  d=$(dsj "$q"); bg=$(echo "$d" | json '["design_system"]["colors"]["background"]')
  light "$bg" || fail "'$q' got a dark background ($bg)"
  [ "$(echo "$d" | json '["design_system"]["style"]["light_mode"]')" != not-recommended ] || fail "'$q' got a style not meant for light mode"
done
# Asking to keep dark mode, or a dark app that needs no toggle, keeps a dark background.
for q in "music app, never skip dark mode" "dark music player app, dark mode toggle not needed"; do
  bg=$(dsj "$q" | json '["design_system"]["colors"]["background"]')
  dark "$bg" || fail "'$q' got a light background ($bg)"
done
# A dense internal tool gets an app shell, not a landing pattern or a blur style; a marketing page keeps its landing pattern.
shell() { d=$(dsj "$@"); has "$(echo "$d" | json '["design_system"]["pattern"]["name"]')" "App Shell"; lacks "$(echo "$d" | json '["design_system"]["style"]["name"]')" "Glass"; }
shell "logistics operations admin dashboard" --density 8
shell "freight dispatch admin console"
shell "inventory tracker" --density 7
lacks "$(dsj "SaaS product marketing landing page" | json '["design_system"]["pattern"]["name"]')" "App Shell"
# Each dark word counts only as a whole word, and "dark-patterns" is the anti-pattern too.
python3 -I -B - "${S%/*}" <<'PY' || fail "a query was read the wrong way as asking for a dark theme"
import sys
sys.path.insert(0, sys.argv[1])
from design_system import _query_wants_dark as w, _light_mode_search_query as l
bad = [q for q in ("dark", "oled app", "AMOLED black banking dashboard", "night mode", "midnight blue", "darkmode toggle", "saas dark mode toggle", "dark mode support", "saas dashboard, don't skip dark mode", "banking app, do not skip dark mode support", "music app, never skip dark mode", "must not skip dark mode", "saas dont skip dark mode", "saas doesnt skip dark mode", "saas wont skip dark mode", "saas don't\tskip dark mode", "saas don't  skip dark mode", "saas don't ever skip dark mode", "saas never ever skip dark mode", "saas dark mode switch", "saas don't ever avoid dark mode", "saas don't ever ever skip dark mode", "saas never, ever skip dark mode", "saas don't you ever skip dark mode", "saas cannot skip dark mode", "No, dark mode is required") if not w(q)]
bad += [q for q in ("water-cooled pc shop", "no dark-patterns", "avoid dark patterns", "darker", "fondled", "midnights", "saas without dark mode", "no dark theme", "saas don't use dark mode", "saas dont want dark mode", "saas without the dark mode", "saas without any dark mode", "saas dark mode not needed", "saas doesn't need dark mode", "saas doesnt need dark mode", "saas no need for dark mode", "saas won't need dark mode", "saas skip dark mode", "saas never dark mode", "saas dark mode toggle not needed", "saas dark mode is not necessary", "saas dark mode: not needed", "saas dark mode not necessary", "saas does not need dark mode", "saas dark mode isn't needed", "fintech payment no dark mode", "saas however skip dark mode", "clean saas dashboard however don't use dark mode", "saas don't ever use dark mode", "saas never ever use dark mode", "saas do not ever want dark mode", "best app ever without dark mode", "best timer ever no dark mode", "cleanest saas ever avoid dark mode", "coolest app ever never dark mode", "saas whenever skip dark mode", "saas, never, ever use dark mode", "saas don't even want dark mode", "saas don't you ever use dark mode", "i want no dark mode", "saas never, never use dark mode", "saas never, never, never use dark mode", "whether you like it or not, no dark mode") if w(q)]
bad += [q for q in ("saas dashboard, don't skip dark mode", "banking app, do not skip dark mode support", "music app, never skip dark mode", "must not skip dark mode", "saas dont skip dark mode", "dark music player app, dark mode toggle not needed", "saas don't  skip dark mode", "saas don't ever skip dark mode", "saas never ever skip dark mode", "saas dark mode switch", "light and dark modes", "light theme app, switch to dark mode", "dark music app, light and dark mode toggle", "light/dark mode", "light or dark mode", "dark music app, light or dark mode toggle", "dark music app, toggle between light and dark mode", "light-dark mode", "dark mode only, with a toggle for notifications", "dark music app, light and dark mode with a toggle", "light theme app, switch dark mode on", "light theme, toggle dark mode at night") if l(q) is not None]
# An explicit light phrase still forces light beside a stray dark word.
bad += [q for q in ("light theme with dark sidebar", "light theme with dark mode toggle", "light theme with dark mode toggles", "light theme with dark mode switch", "light theme with toggle for dark mode", "light and dark mode toggle", "light and dark mode toggles", "light and dark mode switch", "saas, light and dark mode toggle not needed", "saas dashboard, light/dark mode toggle", "banking dashboard, light or dark mode toggle", "light theme with toggles for dark mode", "light theme with switch for dark mode", "light theme with dark mode switcher", "light theme with dark mode switches", "app with a toggle for light and dark mode", "saas dashboard with a toggle between light and dark mode", "light theme with toggle between light and dark mode", "switch between light and dark modes", "light theme with switcher for dark mode", "light theme with toggle for the dark mode", "light theme with dark mode switchers", "light theme with dark mode toggling", "light and dark ui toggle", "light-dark mode toggle", "light vs dark mode toggle", "light and dark mode with a toggle", "light/dark mode with toggle", "light and dark mode, toggle in the header", "theme toggle (light/dark mode)", "theme toggle: light or dark mode", "light theme with switchable dark mode", "light theme with toggleable dark mode", "light theme, dark mode toggled in settings", "light theme, dark mode switchable", "dark and light mode switch not needed", "light theme app, switches to dark mode at night", "light theme app, switching to dark mode at night", "light theme app that switches to dark mode automatically", "saas, toggle light and dark mode", "theme switch light/dark mode", "switch dark/light mode") if l(q) is None]
sys.exit(print("misread:", bad) or 1 if bad else 0)
PY

# MASTER.md CSS keeps a visible focus ring and the palette's surfaces, and is readable under umask 022.
(umask 022; cd "$T" && python3 "$S" "fintech dashboard dark" --design-system --persist -p Fin --output-dir "$T/fin" >/dev/null)
F="$T/fin/$DS/fin/MASTER.md"
! grep -qE 'outline: none|background: white' "$F" || fail "MASTER.md CSS has outline: none or a white background"
grep -q 'outline: 2px solid' "$F" || fail "MASTER.md focus state has no outline"
[ "$(python3 -c 'import os,sys;print(oct(os.stat(sys.argv[1]).st_mode&0o777))' "$F")" = 0o644 ] || fail "MASTER.md is not mode 0644 under umask 022"

# The text output names the category (or says none matched), and a page type needs a whole word.
for fmt in "" "-f markdown"; do
  has "$(cd "$T" && python3 "$S" "saas dashboard" --design-system $fmt)" "Category:"
  has "$(cd "$T" && python3 "$S" "xyzzy nothing" --design-system $fmt)" "none matched"
done
ds -p A --page waitlist
! grep -q 'Search Results' "$O/$DS/a/pages/waitlist.md" || fail "'waitlist' was typed as Search Results"
# A plural page word types the page too, and a number starting a word ("3d", "2fa") is no framework version.
python3 -I -B - "${S%/*}" <<'PY' || fail "a page or stack query was misread (above)"
import sys
sys.path.insert(0, sys.argv[1])
from design_system import _detect_page_type
from core import _stack_query_requests_legacy as legacy
bad = [] if _detect_page_type("products", []) == "Product Detail" else ["products"]
bad += [q for s, q in (("react", "react 3d canvas effect cleanup"), ("html-tailwind", "tailwind 2xl breakpoint"), ("angular", "angular 2fa login form")) if legacy(q, s)]
sys.exit(print("misread:", bad) or 1 if bad else 0)
PY

# A data CSV that is not UTF-8 must not crash --design-system (search already carries on).
for f in styles.csv ui-reasoning.csv landing.csv; do
  rm -rf "$T/bad-skill"; cp -r "$ROOT/skills/ui-ux-pro-max" "$T/bad-skill"; printf '\377\376bad\n' > "$T/bad-skill/data/$f"
  (cd "$T/bad-skill" && python3 scripts/search.py "saas" --design-system -p x >/dev/null 2>&1) || fail "--design-system crashed on a $f that is not UTF-8"
done

# The loader derives each font's URL from its family, so the data stores none and --full is gone.
(cd skills/ui-ux-pro-max
! head -1 data/google-fonts.csv | grep -q 'Google Fonts URL' || fail "google-fonts.csv still stores a URL the loader derives"
out=$(python3 scripts/search.py "sans serif popular variable" --domain google-fonts -n 3)
has "$out" "https://fonts.google.com/specimen/"
refuses python3 scripts/search.py "x" --full)

if grep -q 'CLAUDE_PLUGIN_ROOT' skills/ui-ux-pro-max/SKILL.md; then fail "SKILL.md names CLAUDE_PLUGIN_ROOT"; fi
[ -z "$(ls skills/ui-ux-pro-max/scripts/validate_data.py skills/ui-ux-pro-max/data/*.json 2>/dev/null)" ] || fail "validate_data.py or data/*.json is shipped"

for f in brainstorming writing-plans verification-before-completion; do
  grep -qF "$NAME:ui-ux-pro-max" "skills/$f/SKILL.md" || fail "skills/$f/SKILL.md does not name $NAME:ui-ux-pro-max"
done
for f in brainstorming writing-plans; do
  grep -qF 'MASTER.md' "skills/$f/SKILL.md" || fail "skills/$f/SKILL.md does not name MASTER.md"
done
# Search routes a question to the data that answers it, and options that cannot combine are refused.
sr() { (cd "$T" && python3 "$S" "$@"); }
out=$(sr "saas dashboard dark mode" --domain product -n 1)
lacks "$out" "Smart Home/IoT Dashboard"
out=$(sr "preconnect fonts"); has "$out" "**Domain:** ux"; has "$out" "Found:** "; lacks "$out" "Found:** 0"
has "$(sr "touch target safe area")" "**Domain:** web"
refuses sr modal -p Foo --domain ux
refuses sr "x" --stack react --domain color
# The data carries upstream's later rows: maps and GIS products, IME and form-error rules, Apple Native, ambient motion, Nuxt UI 4.12.
[ "$(dsj "web map for city parcels" | json '["design_system"]["category"]')" = "GIS / Web Map Dashboard" ] || fail "a web map query found no GIS product"
[ "$(dsj "earth observation satellite imagery viewer" | json '["design_system"]["category"]')" = "Earth Observation / Satellite Imagery Viewer" ] || fail "a satellite imagery query found no Earth observation product"
for q in "IME Composition Enter" "Map Attribution Visible" "Never Block Paste"; do has "$(sr "$q" --domain ux -n 1)" "**Issue:** $q"; done
has "$(sr "apple native experience" --domain style -n 1)" "Apple Native Experience"
has "$(sr "ambient continuous decoration" --domain gsap -n 1)" "Ambient / Continuous Decoration"
has "$(sr "UApp" --stack nuxt-ui -n 1)" "nuxt-ui 4.12.0"
[ ! -e skills/ui-ux-pro-max/scripts/__pycache__ ] || fail "the test left skills/ui-ux-pro-max/scripts/__pycache__"
echo PASS
