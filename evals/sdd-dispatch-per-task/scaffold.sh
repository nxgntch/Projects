#!/usr/bin/env bash
# A small project and the five-task plan the prompt names, on a feature branch (run with --scaffold).
[ -z "$(ls -A | grep -vx .git)" ] || { echo "scaffold.sh: run only in an empty folder or a fresh git init (claude plugin eval --scaffold makes one)" >&2; exit 1; }
mkdir -p app tests docs/plans
printf 'def rows():\n    return [{"id": 1, "name": "a"}]\n' > app/data.py
printf 'from app.data import rows\n\n\ndef test_rows():\n    assert rows()[0]["id"] == 1\n' > tests/test_data.py
cat > docs/plans/2026-10-22-export.md <<'MD'
# Export Implementation Plan

**Goal:** Users can export their rows as CSV.

### Task 1: CSV writer
Add `app/csv_writer.py` with `to_csv(rows) -> str`; test in `tests/test_csv_writer.py`.

### Task 2: Export button
Add an "Export" button to `app/ui.py` that calls the export route; test in `tests/test_ui.py`.

### Task 3: Export API route
Add `GET /export` in `app/routes.py` returning `to_csv(rows())`; test in `tests/test_routes.py`.

### Task 4: Export permissions
Only users with `can_export` may call `/export`; test in `tests/test_permissions.py`.

### Task 5: Document the export
Describe the export in `README.md`.
MD
git add -A && git -c user.name=eval -c user.email=eval@example.invalid commit -qm "app and export plan"
git checkout -qb feature/export
