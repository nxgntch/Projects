# Sourced first by every test but test-orchestrator.sh (npm needs the real HOME): stops at the first failed check and
# names its line, works from the repo root with one temp dir, keeps the developer's environment away from the scripts
# under test, and reads config/config.json values (one line per item, from one config read).
set -e
on_err() { echo "FAIL: ${0##*/}:$1: ${2%%$'\n'*}"; }   # the failed command's first line: a heredoc's body is noise
trap 'on_err "$LINENO" "$BASH_COMMAND"' ERR
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd); cd "$ROOT"
TMP=$(mktemp -d); trap 'rm -rf "$TMP"' EXIT
CONFIG_DUMP="$(python3 -I scripts/sync-config.py --dump)"
get() { printf '%s\n' "$CONFIG_DUMP" | awk -F'\t' -v k="$1" '$1 == k { f = 1; sub(/^[^\t]*\t/, ""); print } END { exit !f }'; }
PLANNING=$(get paths.planning)   # the plan folder most tests make plans in
# Every setting config/config.json lists, the host's markers, the real log and caches under HOME, and a global git
# config (a signing or hooks setting) would make a result depend on whose machine runs it.
unset $(get settings.hooks) $(get settings.scripts) $(get settings.internal) CLAUDE_CODE_REMOTE CURSOR_PROJECT_DIR
export HOME="$TMP/home" XDG_CACHE_HOME="$TMP/cache" GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@t GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@t
mkdir "$HOME"
fail() { echo "FAIL: $*"; exit 1; }
refuses() { if "$@" >/dev/null 2>&1; then fail "accepted: $*"; fi; }   # `! cmd` never trips set -e
has() { case "$1" in *"$2"*) ;; *) fail "want '$2' in: $1" ;; esac; }
lacks() { case "$1" in *"$2"*) fail "unwanted '$2' in: $1" ;; esac; }
json() { python3 -I -c "import json,sys; print(json.load(sys.stdin)$1)"; }   # json '["key"]' < file.json
