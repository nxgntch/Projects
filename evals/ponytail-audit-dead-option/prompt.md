---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [ponytail-audit, known-gap]
---

I just inherited this script. Go through all of it and tell me what's wrong and what I can delete.

`report.py`:

```python
import argparse
import json
import time


def write_stats(path, seconds):
    with open(path, "w") as f:
        json.dump({"seconds": seconds}, f)


def write_report(path, rows):
    with open(path, "w") as f:
        json.dump({"rows": rows}, f)


def main():
    p = argparse.ArgumentParser()
    p.add_argument("--rows", type=int, default=10)
    p.add_argument("--timing", action="store_true")
    a = p.parse_args()
    start = time.time()
    rows = list(range(a.rows))
    if a.timing:
        write_stats("out/stats.json", time.time() - start)
    write_report("out/stats.json", rows)


if __name__ == "__main__":
    main()
```
