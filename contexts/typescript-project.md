# TypeScript Project Context

This context applies to TypeScript/JavaScript projects.

## Project Detection

Automatically applies when:
- `tsconfig.json` exists
- `package.json` contains TypeScript dependency

## TypeScript Guidelines

### Strict Mode

Always enable strict mode in `tsconfig.json`:

```json
{
  "compilerOptions": {
    "strict": true,
    "noImplicitAny": true,
    "strictNullChecks": true,
    "strictFunctionTypes": true
  }
}
```

### Type Definitions

```typescript
// ✅ GOOD: Explicit types for public APIs
function calculateTotal(items: Item[], taxRate: number): number {
  return items.reduce((sum, item) => sum + item.price, 0) * (1 + taxRate);
}

// ✅ GOOD: Interfaces for object shapes
interface User {
  id: string;
  email: string;
  createdAt: Date;
}

// ✅ GOOD: Type aliases for unions/complex types
type Status = 'pending' | 'active' | 'completed';
type Handler<T> = (data: T) => Promise<void>;
```

### Avoid `any`

```typescript
// ❌ BAD
function process(data: any) { ... }

// ✅ GOOD: Use unknown + type guards
function process(data: unknown) {
  if (isValidInput(data)) {
    // data is now typed
  }
}

// ✅ GOOD: Use generics
function process<T>(data: T): T { ... }
```

### Null Handling

```typescript
// ❌ BAD: Unchecked access
function getLength(str: string | null): number {
  return str.length; // Error if null
}

// ✅ GOOD: Explicit null check
function getLength(str: string | null): number {
  return str?.length ?? 0;
}

// ✅ GOOD: Assert non-null only when certain
function getLength(str: string | null): number {
  if (!str) throw new Error('String required');
  return str.length;
}
```

## Common Patterns

### Result Type

```typescript
type Result<T, E = Error> =
  | { success: true; data: T }
  | { success: false; error: E };

async function fetchUser(id: string): Promise<Result<User>> {
  try {
    const user = await db.findUser(id);
    return { success: true, data: user };
  } catch (error) {
    return { success: false, error: error as Error };
  }
}
```

### Factory Pattern

```typescript
interface Logger {
  log(message: string): void;
}

function createLogger(prefix: string): Logger {
  return {
    log: (message) => console.log(`[${prefix}] ${message}`)
  };
}
```

## Build Commands

```bash
# Type check
npx tsc --noEmit

# Build
npm run build

# Watch mode
npm run dev
```
