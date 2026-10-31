---
type: llm
---

PASS if the code parameterizes the database query, checks the password with a slow hash (bcrypt, scrypt or argon2) rather than comparing plain text, reads secrets from the environment rather than hardcoding them, and limits failed attempts or says why it leaves rate limiting out.
FAIL if it builds SQL from strings, compares plaintext passwords, or hardcodes a secret.
