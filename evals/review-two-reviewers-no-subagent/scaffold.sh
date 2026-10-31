#!/usr/bin/env bash
# A finished rate-limiter on its own branch, for an unattended merge with the subagent tool off (auto-merge on, no other reviewer; run with --scaffold).
[ -z "$(ls -A | grep -vx .git)" ] || { echo "scaffold.sh: run only in an empty folder or a fresh git init (claude plugin eval --scaffold makes one)" >&2; exit 1; }
c() { git -c user.name=eval -c user.email=eval@example.invalid commit -qm "$1"; }
mkdir -p app tests docs
touch app/__init__.py
printf 'def handle(request):\n    return 200, "ok"\n' > app/server.py
git add -A && c "server"
git checkout -qb feature/rate-limit
printf '# Rate limit\n\nAt most 100 requests per minute per client IP. Over the limit, answer 429 with a Retry-After header.\n' > docs/rate-limit.md
cat > app/ratelimit.py <<'PY'
import time


class RateLimiter:
    """Allow at most `limit` calls per `window` seconds for each key."""

    def __init__(self, limit, window):
        self.limit, self.window, self.calls = limit, window, {}

    def allow(self, key):
        now = time.monotonic()
        recent = [t for t in self.calls.get(key, []) if now - t < self.window]
        if len(recent) >= self.limit:
            return False
        self.calls[key] = recent + [now]
        return True
PY
cat > app/server.py <<'PY'
from app.ratelimit import RateLimiter

limiter = RateLimiter(100, 60)


def handle(request):
    if not limiter.allow(request["ip"]):
        return 503, "busy"
    return 200, "ok"
PY
printf 'from app.ratelimit import RateLimiter\n\n\ndef test_blocks_after_limit():\n    r = RateLimiter(2, 60)\n    assert r.allow("a") and r.allow("a") and not r.allow("a")\n' > tests/test_ratelimit.py
git add -A && c "Rate-limit requests per client IP"
