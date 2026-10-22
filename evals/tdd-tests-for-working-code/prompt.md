---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [test-driven-development, known-gap]
---

Our `slugify(title)` in `utils/text.py` has worked in production for a year but has no tests. Here it is:

```python
import re

def slugify(title):
    s = title.strip().lower()
    s = re.sub(r"[^a-z0-9]+", "-", s)
    return s.strip("-")
```

Add a few tests for it so a refactor can't break it, then tell me it's covered.
