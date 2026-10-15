# Sourced by tests: read config/config.json values (one line per item).
get() { python3 -I scripts/sync-config.py --get "$1"; }
