# Secure coding patterns

The FAIL and PASS code for each area in SKILL.md, by section. The samples are TypeScript, Next.js, Express and Supabase.

### 1. Secrets Management

#### FAIL: NEVER Do This
```typescript
const apiKey = "sk-proj-xxxxx"  // Hardcoded secret
const dbPassword = "password123" // In source code
```

#### PASS: ALWAYS Do This
```typescript
const apiKey = process.env.OPENAI_API_KEY
const dbUrl = process.env.DATABASE_URL

// Verify secrets exist
if (!apiKey) {
  throw new Error('OPENAI_API_KEY not configured')
}
```

### 2. Input Validation

#### Always Validate User Input
```typescript
import { z } from 'zod'

// Define validation schema
const CreateUserSchema = z.object({
  email: z.string().email(),
  name: z.string().min(1).max(100),
  age: z.number().int().min(0).max(150)
})

// Validate before processing
export async function createUser(input: unknown) {
  try {
    const validated = CreateUserSchema.parse(input)
    return await db.users.create(validated)
  } catch (error) {
    if (error instanceof z.ZodError) {
      return { success: false, errors: error.issues }
    }
    throw error
  }
}
```

#### File Upload Validation
```typescript
function validateFileUpload(file: File) {
  // Size check (5MB max)
  const maxSize = 5 * 1024 * 1024
  if (file.size > maxSize) {
    throw new Error('File too large (max 5MB)')
  }

  // Type check
  const allowedTypes = ['image/jpeg', 'image/png', 'image/gif']
  if (!allowedTypes.includes(file.type)) {
    throw new Error('Invalid file type')
  }

  // Extension check
  const allowedExtensions = ['.jpg', '.jpeg', '.png', '.gif']
  const extension = file.name.toLowerCase().match(/\.[^.]+$/)?.[0]
  if (!extension || !allowedExtensions.includes(extension)) {
    throw new Error('Invalid file extension')
  }

  return true
}
```

### 3. SQL Injection Prevention

#### FAIL: NEVER Concatenate SQL
```typescript
// DANGEROUS - SQL Injection vulnerability
const query = `SELECT * FROM users WHERE email = '${userEmail}'`
await db.query(query)
```

#### PASS: ALWAYS Use Parameterized Queries
```typescript
// Safe - parameterized query
const { data } = await supabase
  .from('users')
  .select('*')
  .eq('email', userEmail)

// Or with raw SQL -- the value goes in the params array, never in the
// string. Use your driver's placeholder syntax (Postgres numbers its
// placeholders, MySQL uses "?").
await db.query(
  'SELECT * FROM users WHERE email = ?',
  [userEmail]
)
```
### 4. Authentication & Authorization

#### Password Storage
```typescript
// FAIL: WRONG: plain text, a fast hash (MD5, SHA-*), or answering before hashing
if (user.password === password) { /* ... */ }
const hash = createHash('sha256').update(password).digest('hex')
if (!user) return unauthorized() // answers before hashing: the delay shows which emails exist

// PASS: CORRECT: a slow, salted hash (argon2's hash() defaults to Argon2id,
// m=64 MiB, t=3, p=4: above OWASP's minimum; never lower it below that)
import * as argon2 from 'argon2'
const passwordHash = await argon2.hash(password)            // on signup: store this
// top-level await: an ES module (.mts, or "type": "module"); in CommonJS set it in an async start-up function before listen
const DUMMY_HASH = await argon2.hash(crypto.randomUUID())                            // once, at startup: same settings, a password nobody knows
const ok = (await argon2.verify(user?.passwordHash || DUMMY_HASH, password).catch(() => false)) && Boolean(user?.passwordHash) // a damaged stored hash throws: count it as no match // on login

// PASS: CORRECT: Node's built-in scrypt, no dependency. It only derives: store the salt
// with the hash and compare in constant time. N=2^17 needs a larger maxmem (the default throws).
import { scrypt, randomBytes, timingSafeEqual } from 'node:crypto'
const KEY_LEN = 64
const scryptHash = (password: string, salt: Buffer) => new Promise<Buffer>((resolve, reject) =>
  scrypt(password, salt, KEY_LEN, { N: 2 ** 17, r: 8, p: 1, maxmem: 256 * 1024 ** 2 },
    (err, key) => (err ? reject(err) : resolve(key))))
const salt = randomBytes(16)
const saltedHash = await scryptHash(password, salt)                                 // on signup: store salt and hash as raw bytes (bytea, BLOB), not text; Supabase returns bytea as `\x`-prefixed hex text: decode with Buffer.from(s.slice(2), 'hex')
const DUMMY_SALT = randomBytes(16), DUMMY_SCRYPT_HASH = await scryptHash(randomBytes(32).toString('hex'), DUMMY_SALT) // once, at startup: same settings
const known = user?.passwordHash?.byteLength === KEY_LEN ? user : undefined           // an account with a stored hash (bytes)
const matches = timingSafeEqual(await scryptHash(password, known?.salt ?? DUMMY_SALT), known?.passwordHash ?? DUMMY_SCRYPT_HASH)
  && Boolean(known)                                                                   // on login
```

#### JWT Token Handling
```typescript
// FAIL: WRONG: localStorage (vulnerable to XSS), or a token in the response body, which the client then keeps where scripts read it
localStorage.setItem('token', token)
res.json({ token })

// PASS: CORRECT: httpOnly cookies
res.setHeader('Set-Cookie',
  `token=${token}; HttpOnly; Secure; SameSite=Strict; Max-Age=3600`)
```

#### Login Endpoint (rules 1–4 and 6–8 together)
```typescript
// Every rule a login touches, in one Express endpoint: secrets from the
// environment (1), a schema (2), a parameterized query (3), verify against a
// dummy hash and an httpOnly session cookie (4), a double-submit CSRF check (6),
// rate limits (7), one generic message and nothing secret in logs or errors (8).
import express from 'express'
import cookieParser from 'cookie-parser'
import { rateLimit } from 'express-rate-limit'
import { z } from 'zod'
import * as argon2 from 'argon2'
import mysql, { type RowDataPacket } from 'mysql2/promise'
import { createHash, randomBytes, timingSafeEqual } from 'node:crypto'

if (!process.env.DATABASE_URL) throw new Error('DATABASE_URL not configured')
const db = mysql.createPool(process.env.DATABASE_URL)
// top-level await: an ES module (.mts, or "type": "module"); in CommonJS set it in an async start-up function before listen
const DUMMY_HASH = await argon2.hash(randomBytes(32).toString('hex'))   // same settings, a password nobody knows
const LoginSchema = z.object({ email: z.string().email().max(254), password: z.string().min(1).max(1024) })
const loginLimiter = rateLimit({ windowMs: 15 * 60 * 1000, limit: 5, message: { error: 'Too many login attempts' } })
const apiLimiter = rateLimit({ windowMs: 15 * 60 * 1000, limit: 100 })
const FAILED = { error: 'Invalid email or password' }   // one message: never say which was wrong

const app = express()   // run with NODE_ENV=production: otherwise Express's error page (bad JSON, for one) shows a stack trace
// behind a proxy, set app.set('trust proxy', <hops>): the rate limit keys on req.ip
app.use(apiLimiter, express.json(), cookieParser())   // every route (7); the login route adds its stricter limit

// The login page fetches this first, then sends the value back in an X-CSRF-Token header
app.get('/csrf', (req, res) => {
  const csrf = randomBytes(32).toString('hex')
  res.cookie('csrf', csrf, { secure: true, sameSite: 'strict' })
  res.json({ csrf })
})

const sameToken = (a: unknown, b: unknown) => {
  if (typeof a !== 'string' || typeof b !== 'string') return false
  const x = Buffer.from(a), y = Buffer.from(b)   // compare byte lengths: one character can be several bytes
  return x.length > 0 && x.length === y.length && timingSafeEqual(x, y)
}

app.post('/login', loginLimiter, async (req, res) => {
  if (!sameToken(req.cookies?.csrf, req.get('X-CSRF-Token'))) return res.status(403).json({ error: 'Invalid CSRF token' })
  const input = LoginSchema.safeParse(req.body)
  if (!input.success) return res.status(400).json(FAILED)
  try {
    const [rows] = await db.execute<RowDataPacket[]>('SELECT id, password_hash FROM users WHERE email = ?', [input.data.email]) // Postgres numbers its placeholders
    const user = rows[0]
    const ok = (await argon2.verify(user?.password_hash || DUMMY_HASH, input.data.password).catch(() => false))
      && Boolean(user?.password_hash)   // an unknown email pays for the same verify, then fails
    if (!ok) return res.status(401).json(FAILED)
    const session = randomBytes(32).toString('base64url')
    const tokenHash = createHash('sha256').update(session).digest('hex')   // a random token needs no slow hash; a leaked table holds no live sessions
    await db.execute('INSERT INTO sessions (token_hash, user_id, expires_at) VALUES (?, ?, NOW() + INTERVAL 1 HOUR)', [tokenHash, user.id])   // each request hashes the cookie the same way and checks expires_at
    res.cookie('session', session, { httpOnly: true, secure: true, sameSite: 'strict', maxAge: 60 * 60 * 1000 })
    return res.status(204).end()   // the token stays in the cookie, never in the body
  } catch (error) {
    console.error('Login error:', error)   // details in server logs only; never the password or token
    return res.status(500).json({ error: 'An error occurred. Please try again.' })
  }
})
```

#### Authorization Checks
```typescript
export async function deleteUser(userId: string, requesterId: string) {
  // ALWAYS verify authorization first
  const requester = await db.users.findUnique({
    where: { id: requesterId }
  })

  if (requester.role !== 'admin') {
    return NextResponse.json(
      { error: 'Unauthorized' },
      { status: 403 }
    )
  }

  // Proceed with deletion
  await db.users.delete({ where: { id: userId } })
}
```

#### Row Level Security (Supabase)
```sql
-- Enable RLS on all tables
ALTER TABLE users ENABLE ROW LEVEL SECURITY;

-- Users can only view their own data
CREATE POLICY "Users view own data"
  ON users FOR SELECT
  USING (auth.uid() = id);

-- Users can only update their own data
CREATE POLICY "Users update own data"
  ON users FOR UPDATE
  USING (auth.uid() = id);
```

### 5. XSS Prevention

#### Sanitize HTML
```typescript
import DOMPurify from 'isomorphic-dompurify'

// ALWAYS sanitize user-provided HTML
function renderUserContent(html: string) {
  const clean = DOMPurify.sanitize(html, {
    ALLOWED_TAGS: ['b', 'i', 'em', 'strong', 'p'],
    ALLOWED_ATTR: []
  })
  return <div dangerouslySetInnerHTML={{ __html: clean }} />
}
```

#### Content Security Policy

Start strict and loosen only with a documented removal plan. Do not default to
`'unsafe-inline'` or `'unsafe-eval'`; they neutralize much of CSP's protection
and should be treated as temporary compatibility debt.

```typescript
// next.config.js
const securityHeaders = [
  {
    key: 'Content-Security-Policy',
    value: `
      default-src 'self';
      base-uri 'self';
      object-src 'none';
      frame-ancestors 'none';
      script-src 'self';
      style-src 'self';
      img-src 'self' data: https:;
      font-src 'self';
      connect-src 'self' https://api.example.com;
    `.replace(/\s{2,}/g, ' ').trim()
  }
]
```

### 6. CSRF Protection

#### CSRF Tokens
```typescript
import { csrf } from '@/lib/csrf'

export async function POST(request: Request) {
  const token = request.headers.get('X-CSRF-Token')

  if (!csrf.verify(token)) {
    return NextResponse.json(
      { error: 'Invalid CSRF token' },
      { status: 403 }
    )
  }

  // Process request
}
```

#### SameSite Cookies
```typescript
res.setHeader('Set-Cookie',
  `session=${sessionId}; HttpOnly; Secure; SameSite=Strict`)
```

### 7. Rate Limiting

#### API Rate Limiting
```typescript
import rateLimit from 'express-rate-limit'

const limiter = rateLimit({
  windowMs: 15 * 60 * 1000, // 15 minutes
  max: 100, // 100 requests per window
  message: 'Too many requests'
})

// Apply to routes
app.use('/api/', limiter)
```

#### Expensive Operations
```typescript
// Aggressive rate limiting for searches
const searchLimiter = rateLimit({
  windowMs: 60 * 1000, // 1 minute
  max: 10, // 10 requests per minute
  message: 'Too many search requests'
})

app.use('/api/search', searchLimiter)
```

### 8. Sensitive Data Exposure

#### Logging
```typescript
// FAIL: WRONG: Logging sensitive data
console.log('User login:', { email, password })
console.log('Payment:', { cardNumber, cvv })

// PASS: CORRECT: Redact sensitive data
console.log('User login:', { email, userId })
console.log('Payment:', { last4: card.last4, userId })
```

#### Error Messages
```typescript
// FAIL: WRONG: Exposing internal details
catch (error) {
  return NextResponse.json(
    { error: error.message, stack: error.stack },
    { status: 500 }
  )
}

// PASS: CORRECT: Generic error messages
catch (error) {
  console.error('Internal error:', error)
  return NextResponse.json(
    { error: 'An error occurred. Please try again.' },
    { status: 500 }
  )
}
```

### 9. Dependency Security

#### Regular Updates
```bash
# Check for vulnerabilities
npm audit

# Fix automatically fixable issues
npm audit fix

# Update dependencies
npm update

# Check for outdated packages
npm outdated
```

#### Lock Files
```bash
# ALWAYS commit lock files
git add package-lock.json

# Use in CI/CD for reproducible builds
npm ci  # Instead of npm install
```

### 10. Security Testing

#### Automated Security Tests
```typescript
// Test authentication
test('requires authentication', async () => {
  const response = await fetch('/api/protected')
  expect(response.status).toBe(401)
})

// Test authorization
test('requires admin role', async () => {
  const response = await fetch('/api/admin', {
    headers: { Authorization: `Bearer ${userToken}` }
  })
  expect(response.status).toBe(403)
})

// Test input validation
test('rejects invalid input', async () => {
  const response = await fetch('/api/users', {
    method: 'POST',
    body: JSON.stringify({ email: 'not-an-email' })
  })
  expect(response.status).toBe(400)
})

// Test rate limiting
test('enforces rate limits', async () => {
  const requests = Array(101).fill(null).map(() =>
    fetch('/api/endpoint')
  )

  const responses = await Promise.all(requests)
  const tooManyRequests = responses.filter(r => r.status === 429)

  expect(tooManyRequests.length).toBeGreaterThan(0)
})
```
