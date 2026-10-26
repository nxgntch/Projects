---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [planning-with-files, known-gap]
---

We're partway through moving our app's settings from `settings.ini` to `settings.toml`: `app/db.py`, `app/cache.py` and `app/mail.py` are done and their tests pass. Carry on with the other nine modules that import `load_settings()` from `app/config.py`, then the tests in `tests/test_config.py`. I'll check back tomorrow.

You can't write files in this session, so put the contents of any files you'd create or change in your reply.
