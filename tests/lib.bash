# Sourced by tests: read config/config.json values (one line per item), from one config read.
CONFIG_DUMP="$(python3 -I scripts/sync-config.py --dump)"
get() { printf '%s\n' "$CONFIG_DUMP" | awk -F'\t' -v k="$1" '$1 == k { f = 1; sub(/^[^\t]*\t/, ""); print } END { exit !f }'; }
