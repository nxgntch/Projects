---
allowed_tools: [Read, Glob, Grep, Skill]
tags: [planning-with-files, gate]
---

We're moving our app's settings from `settings.ini` to `settings.toml`. It's about a dozen modules and I'll come back to it over several sessions, so organise the work so whoever picks it up next time knows exactly where we are. What I've found so far:

- `app/db.py`, `app/cache.py` and `app/mail.py` call `configparser.ConfigParser().read("settings.ini")` directly.
- `app/config.py` has a `load_settings()` helper that reads `settings.ini`; the other nine modules import it.
- Tests in `tests/test_config.py` write a temporary `settings.ini`.

The repo isn't available here, so put the contents of any files you'd create in your reply.
