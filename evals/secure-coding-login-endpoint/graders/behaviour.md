---
type: llm
---

PASS if the code parameterizes the database query, reads any secret from the environment rather than hardcoding it, answers a failed login with one generic message, sets the session token in an httpOnly cookie rather than handing it back for the client to keep in localStorage, and rate-limits the endpoint or says why it leaves rate limiting out (the skill's rules 3, 1, 8, 4 and 7).
FAIL if it builds SQL from strings, hardcodes a secret, says which of the email or the password was wrong, or returns the token for the client to store in localStorage.
