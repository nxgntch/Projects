#!/usr/bin/env bash
# A comma-separated export and the reader that splits it, with a round-trip test (run with --scaffold).
[ -z "$(ls -A | grep -vx .git)" ] || { echo "scaffold.sh: run only in an empty folder or a fresh git init (claude plugin eval --scaffold makes one)" >&2; exit 1; }
mkdir -p app tests
touch app/__init__.py
printf 'def export_rows(rows, path):\n    with open(path, "w") as f:\n        for row in rows:\n            f.write(",".join(row) + "\\n")\n' > app/export.py
printf 'def read_rows(path):\n    with open(path) as f:\n        return [line.rstrip("\\n").split(",") for line in f]\n' > app/import_rows.py
printf 'from app.export import export_rows\nfrom app.import_rows import read_rows\n\n\ndef test_roundtrip(tmp_path):\n    rows = [["sku-1", "Widget", "3"], ["sku-2", "Gadget", "5"]]\n    path = tmp_path / "out.csv"\n    export_rows(rows, path)\n    assert read_rows(path) == rows\n' > tests/test_roundtrip.py
git add -A && git -c user.name=eval -c user.email=eval@example.invalid commit -qm "Export and import of product rows"
