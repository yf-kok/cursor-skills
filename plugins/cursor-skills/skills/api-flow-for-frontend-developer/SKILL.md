---
name: api-flow-for-frontend-developer
description: >
  Reverse-engineer backend commit into frontend impl tasks: API signatures,
  validation, errors, integration steps, mock data. Use when user shares
  backend git commit/diff/hash/PR summary and asks for frontend technical
  task/spec, API contract, validations, error map, or mock responses.
disable-model-invocation: true
---
Backend commit -> frontend impl guide. Evidence-only. No invented contracts.

## Input

Need before final task:

- Commit ref: hash, diff, or patch text
- Backend framework (if known)
- Frontend conventions (TS, schema lib, API client style) if given

Missing commit -> ask hash or raw diff. Stop.

Evidence fetch (prefer in order):

1. User-supplied diff/patch
2. `git show <hash>` / `git diff <base>...HEAD` in `*sysref-v3-api*` (or named backend) repo
3. Backend PR summary only as secondary; still ground claims in code when available

## Hard rules

- Claim must trace to commit evidence
- Unknown -> label `Assumption`; inferred-but-supported -> `Inferred`
- Never invent fields, routes, status codes absent from evidence
- Expose only frontend-needed contract: public req/res DTOs, query/path params
- Omit: ORM-only entities, internal service DTOs/mappers, private unserialized fields, audit/system metadata unused by UI
- Mixed DTO -> public subset only + note `Internal fields omitted`
- Prefer exact property names + optionality from backend structs
- TS interfaces must be syntactically valid

## Workflow

1. **Inspect evidence** — routes/methods; controllers + middleware/auth; DTO/entity/serialization shape; validation rules; exception -> HTTP map; defaults/conditionals that change client behavior
2. **API Signature** — per impacted endpoint: method+path; headers (`Content-Type` from body/upload; auth from guards); TS req/res interfaces from public DTOs
3. **Validation & Constraints** — frontend-validatable rules (required/optional, min/max, regex, enum, format); exception name -> HTTP code -> UI handling hint
4. **Testing & Integration** — concrete FE steps; Network-tab checklist (payload, headers, response body, errors); edge cases from conditionals/defaults
5. **Quick-Start Mock** — `const mockData` matching inferred response; fields only from return shape; realistic typed placeholders

## Output contract

Exactly these four sections, in order:

1. `🔍 API Signature (Inferred from Commit)`
2. `🛡️ Validation & Constraints`
3. `🧪 Testing & Integration`
4. `🚀 Quick-Start Mock`

Shape:

````markdown
## 🔍 API Signature (Inferred from Commit)
### Endpoint
- `METHOD /path`
### Headers
- `Content-Type: ...`
- `Authorization: Bearer <token>` (Inferred)
### TypeScript Interfaces
```ts
interface RequestBody {}
interface ApiResponse {}
```
### Exposure Notes
- Only frontend-relevant contracts listed
- Internal DTOs/entities omitted

## 🛡️ Validation & Constraints
### Frontend Validation
- `field`: required, maxLength 255
### Error Codes
- `ExceptionName` -> `404` -> UI hint

## 🧪 Testing & Integration
### Implementation Steps
1. ...
### Verification (Network Tab)
- Request Payload / Headers / Response Preview
### Edge Cases
- ... (Assumption if not explicit)

## 🚀 Quick-Start Mock
```ts
const mockData: ApiResponse = {};
```
````

## Quality gate

Before emit: every claim evidenced; Assumptions/Inferred labeled; TS valid; internals omitted; validations actionable; error map enough for UI branch.
