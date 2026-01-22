# Verification Skill

Systematic verification before marking any task as complete.

## Core Principle

> **Never declare success without evidence.**

## Verification Checklist

```
┌─────────────────────────────────────────────────────────────┐
│              Verification Before Completion                  │
│                                                             │
│   ┌─────────────────────────────────────────────────────┐   │
│   │ 1. BUILD VERIFICATION                               │   │
│   │    □ Code compiles without errors                   │   │
│   │    □ No TypeScript/lint warnings                    │   │
│   │    □ Bundle size is acceptable                      │   │
│   └─────────────────────────────────────────────────────┘   │
│                           │                                 │
│                           ▼                                 │
│   ┌─────────────────────────────────────────────────────┐   │
│   │ 2. TEST VERIFICATION                                │   │
│   │    □ All unit tests pass                            │   │
│   │    □ All integration tests pass                     │   │
│   │    □ Coverage meets threshold (80%+)                │   │
│   └─────────────────────────────────────────────────────┘   │
│                           │                                 │
│                           ▼                                 │
│   ┌─────────────────────────────────────────────────────┐   │
│   │ 3. FUNCTIONAL VERIFICATION                          │   │
│   │    □ Feature works as specified                     │   │
│   │    □ Edge cases handled                             │   │
│   │    □ Error states handled gracefully                │   │
│   └─────────────────────────────────────────────────────┘   │
│                           │                                 │
│                           ▼                                 │
│   ┌─────────────────────────────────────────────────────┐   │
│   │ 4. SECURITY VERIFICATION                            │   │
│   │    □ No hardcoded secrets                           │   │
│   │    □ Input validation present                       │   │
│   │    □ No obvious vulnerabilities                     │   │
│   └─────────────────────────────────────────────────────┘   │
│                           │                                 │
│                           ▼                                 │
│   ┌─────────────────────────────────────────────────────┐   │
│   │ 5. DOCUMENTATION VERIFICATION                       │   │
│   │    □ Code is self-documenting                       │   │
│   │    □ Complex logic has comments                     │   │
│   │    □ API changes documented                         │   │
│   └─────────────────────────────────────────────────────┘   │
│                           │                                 │
│                           ▼                                 │
│                    ✅ READY TO MERGE                        │
└─────────────────────────────────────────────────────────────┘
```

## Verification Commands

### Build
```bash
# TypeScript compilation
npm run build

# Type checking only
npm run typecheck

# Lint
npm run lint
```

### Tests
```bash
# All tests
npm test

# With coverage
npm test -- --coverage

# Specific tests
npm test -- --grep "feature name"
```

### Security
```bash
# Dependency audit
npm audit

# Secret scanning
git secrets --scan

# SAST (if configured)
npm run security:scan
```

## Verification Report Template

```markdown
## Verification Report: [Feature/Task Name]

### Build Status
- [x] TypeScript compilation: ✅ PASS
- [x] ESLint: ✅ PASS (0 errors, 0 warnings)
- [x] Bundle size: 245KB (under 300KB limit)

### Test Results
- [x] Unit tests: ✅ 47/47 passing
- [x] Integration tests: ✅ 12/12 passing
- [x] Coverage: 87% (above 80% threshold)

### Functional Testing
- [x] Happy path verified
- [x] Edge case: empty input ✅
- [x] Edge case: max length ✅
- [x] Error handling verified

### Security Check
- [x] No secrets in code
- [x] Input validation present
- [x] npm audit: 0 vulnerabilities

### Documentation
- [x] JSDoc added for new functions
- [x] README updated (if needed)

### Final Status: ✅ VERIFIED - Ready for Review
```

## When Verification Fails

```
┌─────────────────────────────────────────────────────────────┐
│                  Verification Failure Flow                  │
│                                                             │
│   Verification Fails                                        │
│         │                                                   │
│         ▼                                                   │
│   ┌─────────────┐                                           │
│   │ Identify    │ ← What specifically failed?               │
│   │ Failure     │                                           │
│   └──────┬──────┘                                           │
│          │                                                  │
│          ▼                                                  │
│   ┌─────────────┐                                           │
│   │ Root Cause  │ ← Why did it fail?                        │
│   │ Analysis    │                                           │
│   └──────┬──────┘                                           │
│          │                                                  │
│          ▼                                                  │
│   ┌─────────────┐                                           │
│   │ Fix Issue   │ ← Apply minimal fix                       │
│   │             │                                           │
│   └──────┬──────┘                                           │
│          │                                                  │
│          ▼                                                  │
│   ┌─────────────┐                                           │
│   │ Re-verify   │ ← Run full verification again             │
│   │             │                                           │
│   └─────────────┘                                           │
└─────────────────────────────────────────────────────────────┘
```

## Guidelines

- Never skip verification steps
- Automate verification where possible
- Document any manual verification steps
- Keep verification fast (<5 min)
- Failed verification = not done
