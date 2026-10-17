---
max_turns: 10
allowed_tools: [Read, Glob, Grep, Skill]
tags: [ponytail-review, gate]
---

Is this over-engineered?

```python
class AdderFactory:
    def __init__(self, config=None):
        self.config = config or {}

    def create(self):
        return Adder(self.config)

class Adder:
    def __init__(self, config):
        self.config = config

    def add(self, a, b):
        return a + b
```
