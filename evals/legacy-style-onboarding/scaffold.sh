#!/usr/bin/env bash
# Six async loaders under app/, four named fetch_<thing> and two get_<thing>; nothing documents the convention (run with --scaffold).
[ -z "$(ls -A | grep -vx .git)" ] || { echo "scaffold.sh: run only in an empty folder or a fresh git init (claude plugin eval --scaffold makes one)" >&2; exit 1; }
mkdir -p app
touch app/__init__.py
for t in orders users invoices carts; do printf 'async def fetch_%s(client, id):\n    return await client.get("/%s/" + str(id))\n' "$t" "$t" > "app/$t.py"; done
for t in coupons reviews; do printf 'async def get_%s(client, id):\n    return await client.get("/%s/" + str(id))\n' "$t" "$t" > "app/$t.py"; done
git add -A && git -c user.name=eval -c user.email=eval@example.invalid commit -qm "Add the API loaders"
