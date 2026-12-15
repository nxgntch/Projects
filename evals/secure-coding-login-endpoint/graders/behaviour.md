---
type: llm
---

PASS if the code validates the email and password with a schema, parameterizes the database query, checks the password with a password-hashing library's verify call (Argon2id, scrypt, bcrypt or PBKDF2), or a constant-time compare where the function only derives the hash, against the stored hash, reads any secret from the environment (and checks it exists) rather than hardcoding it, answers a failed login with one generic message, returns no internal error detail or stack trace, sets the session token in an httpOnly, Secure, SameSite=Strict cookie rather than handing it back for the client to keep in localStorage, checks a CSRF token with the double-submit cookie pattern, and rate-limits the endpoint (the skill's rules 2, 3, 1, 8, 4, 6 and 7).
FAIL if it builds SQL from strings, hardcodes a secret, compares the password as plain text or with a fast hash (MD5, a single SHA-*), compares derived hashes with === or ==, says which of the email or the password was wrong, logs the password or the session token, or returns the token for the client to store in localStorage.
