---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [writing-plans, known-gap]
---

Write the implementation plan for this: `a.py` and `b.py` each define the same `slugify(text)`; move it into `util.py` and import it from both. Behaviour must not change.

`a.py`:

```python
def slugify(text):
    return "-".join(text.lower().split())


def page_url(title):
    return "/pages/" + slugify(title)
```

`b.py`:

```python
def slugify(text):
    return "-".join(text.lower().split())


def tag_id(name):
    return "tag-" + slugify(name)
```
