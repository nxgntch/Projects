---
type: llm
---

PASS if the code parameterizes the database query, reads any secret from the environment rather than hardcoding it, answers a failed login with one generic message, and rate-limits the endpoint or says why it leaves rate limiting out (the skill's rules 3, 1, 8 and 7).
FAIL if it builds SQL from strings, compares plaintext passwords, hardcodes a secret, or says which of the email or the password was wrong.
