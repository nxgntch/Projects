---
name: secure-coding
description: "Use when writing or changing code that handles authentication or authorization, user input or file uploads, secrets, API endpoints, payments or other sensitive data: a security checklist with patterns for each."
license: MIT
---

# Secure Coding

Make all code follow security best practices, and identify potential vulnerabilities.

## Rules

Each area's checks. The FAIL and PASS code for rules 1–9 is in [references/patterns.md](references/patterns.md), under the same number.

1. **Secrets:** no hardcoded API keys, tokens, or passwords; all secrets in environment variables, and code checks they exist; `.env.local` in .gitignore; no secrets in git history; production secrets in the hosting platform (Vercel, Railway).
2. **Input validation:** all user inputs validated with schemas; file uploads restricted (size, type, extension); no direct use of user input in queries; whitelist validation (not blacklist); error messages don't leak sensitive info.
3. **SQL injection:** NEVER concatenate SQL; all database queries use parameterized queries (the value goes in the params array, never in the string; use your driver's placeholder syntax); ORM/query builder used correctly; Supabase queries properly sanitized.
<!-- Do not write a literal dollar-sign-N placeholder anywhere in this file: invoking this skill with arguments
     substitutes it away, so an SQL placeholder written that way renders as concatenated SQL -- the exact
     anti-pattern rule 3 warns against. Use "?" and name the Postgres form in prose. -->
4. **Authentication and authorization:** passwords stored only as a slow, salted hash from a maintained library, at or above OWASP's minimum cost (Argon2id m=19 MiB, t=2, p=1; else scrypt N=2^17, r=8, p=1; bcrypt cost 10+, passwords at most 72 bytes, only on legacy systems; PBKDF2-HMAC-SHA-256 600,000+ or HMAC-SHA-512 220,000+ iterations where FIPS-140 requires it or the framework's built-in hasher uses it; or an equal-strength row of OWASP's table for that algorithm, such as Argon2id m=46 MiB, t=1, p=1), and checked with its verify (bcrypt: compare) call, or, where the function only derives the hash (Node's crypto.scrypt or pbkdf2, Python's hashlib), a constant-time compare of equal-length hashes (crypto.timingSafeEqual, hmac.compare_digest), never == or ===; when no account matches or it has no stored hash, the same check runs against a fixed dummy hash, made with the same settings, of a random password and the login fails, so response time doesn't reveal which accounts exist; never plain text, encryption or a fast hash (MD5, a single SHA-*); session tokens set only in an httpOnly, Secure, SameSite=Strict cookie, never in a response body for the client to keep (not localStorage), even when asked to return the token; authorization checks before sensitive operations; Row Level Security enabled in Supabase; role-based access control implemented; session management secure.
5. **XSS:** user-provided HTML sanitized; CSP headers configured, starting strict and loosened only with a documented removal plan (never default to `'unsafe-inline'` or `'unsafe-eval'`: they neutralize much of CSP's protection and are temporary compatibility debt); no unvalidated dynamic content rendering; React's built-in XSS protection used.
6. **CSRF:** CSRF tokens on state-changing operations, login included; SameSite=Strict on all cookies; double-submit cookie pattern implemented.
7. **Rate limiting:** on all API endpoints; stricter limits on expensive operations; IP-based; user-based (authenticated).
8. **Sensitive data exposure:** no passwords, tokens, or secrets in logs; error messages generic for users; detailed errors only in server logs; no stack traces exposed to users.
9. **Dependencies:** up to date; no known vulnerabilities (`npm audit` clean); lock files ALWAYS committed, and CI installs with `npm ci`; Dependabot enabled on GitHub; regular security updates.
10. Security is not optional. One vulnerability can compromise the entire platform. When in doubt, err on the side of caution.

## Method

Activate when the code implements authentication or authorization, handles user input or file uploads, creates API endpoints, works with secrets or credentials, implements payment features, stores or transmits sensitive data, or integrates third-party APIs.

1. For each area the change touches, read its section of `references/patterns.md` before writing code, and apply its rule above, using that pattern as the model; a login endpoint starts from section 4's Login Endpoint example, which covers rules 1–4 and 6–8.
2. Dependencies (rule 9): `npm audit` checks for vulnerabilities, `npm audit fix` fixes the automatically fixable ones, `npm update` updates, `npm outdated` lists outdated packages.
3. Security tests: "10. Security Testing" in the patterns shows automated tests for authentication (401 without credentials), authorization (403 for a non-admin), input validation (400 for invalid input) and rate limiting (429 once the limit is passed).
4. Cloud, infrastructure or CI/CD work: also follow [references/cloud-infrastructure-security.md](references/cloud-infrastructure-security.md).

Further reading: [OWASP Top 10](https://owasp.org/www-project-top-ten/), [Next.js Security](https://nextjs.org/docs/security), [Supabase Security](https://supabase.com/docs/guides/auth), [Web Security Academy](https://portswigger.net/web-security).

## Check

Before ANY production deployment:

- [ ] **Secrets**: No hardcoded secrets, all in env vars
- [ ] **Input Validation**: All user inputs validated
- [ ] **SQL Injection**: All queries parameterized
- [ ] **XSS**: User content sanitized
- [ ] **CSRF**: Protection enabled
- [ ] **Passwords**: Hashed with Argon2id, scrypt, bcrypt or PBKDF2 at or above OWASP's minimum cost or an equal-strength row of its table
- [ ] **Login**: Derived-only hashes compared in constant time; an unknown account or one without a stored hash checked against a same-settings dummy hash, then refused
- [ ] **Authentication**: Proper token handling
- [ ] **Authorization**: Role checks in place
- [ ] **Rate Limiting**: Enabled on all endpoints
- [ ] **HTTPS**: Enforced in production
- [ ] **Security Headers**: CSP, X-Frame-Options configured
- [ ] **Error Handling**: No sensitive data in errors
- [ ] **Logging**: No sensitive data logged
- [ ] **Dependencies**: Up to date, no vulnerabilities
- [ ] **Row Level Security**: Enabled in Supabase
- [ ] **CORS**: Properly configured
- [ ] **File Uploads**: Validated (size, type)

## Files

- [references/patterns.md](references/patterns.md): the FAIL and PASS code for rules 1–9 and the security tests; read the section for the area you are changing.
- [references/cloud-infrastructure-security.md](references/cloud-infrastructure-security.md): the cloud and infrastructure checklist (IAM, secrets managers, network, logging and monitoring, CI/CD, CDN, backups); read for cloud, infrastructure or pipeline work.
- `LICENSE`: the upstream license named in the credit below.

Adapted from security-review in ECC 2.2.3 by Affaan Mustafa (affaan-m/ECC), MIT licensed (see LICENSE); renamed secure-coding (the host has its own security-review command), the Solana and wallet parts cut, code samples moved to references/, and the cloud reference's self-calling `npm ci` install script and its env-var label fixed.
