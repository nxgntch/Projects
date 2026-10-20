---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [ponytail-debt, known-gap]
---

Before we ship, which deliberate shortcuts did we leave in this code that we'll need to come back to?

`cache.py`:

```python
# shortcut: in-memory dict, move to Redis when we run more than one worker
_cache = {}
```

`search.js`:

```js
// shortcut: linear scan; index it past 10k rows
function find(rows, id) { return rows.find(r => r.id === id); }
```

`retry.py`:

```python
# shortcut: no retries
def send(msg):
    return post(msg)
```
