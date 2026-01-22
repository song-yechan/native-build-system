# React Project Context

This context applies to React projects.

## Project Detection

Automatically applies when:
- `react` in `package.json` dependencies
- `.jsx` or `.tsx` files present

## Component Guidelines

### Functional Components

```typescript
// ✅ GOOD: Typed functional component
interface ButtonProps {
  label: string;
  onClick: () => void;
  disabled?: boolean;
}

function Button({ label, onClick, disabled = false }: ButtonProps) {
  return (
    <button onClick={onClick} disabled={disabled}>
      {label}
    </button>
  );
}
```

### Hooks Rules

1. Only call hooks at the top level
2. Only call hooks from React functions
3. Use custom hooks to share logic

```typescript
// ✅ GOOD: Custom hook
function useDebounce<T>(value: T, delay: number): T {
  const [debouncedValue, setDebouncedValue] = useState<T>(value);

  useEffect(() => {
    const handler = setTimeout(() => setDebouncedValue(value), delay);
    return () => clearTimeout(handler);
  }, [value, delay]);

  return debouncedValue;
}
```

### State Management

```typescript
// Simple state: useState
const [count, setCount] = useState(0);

// Complex state: useReducer
const [state, dispatch] = useReducer(reducer, initialState);

// Global state: Context + useReducer or external library
```

## Performance Patterns

### Memoization

```typescript
// Memoize expensive calculations
const expensiveValue = useMemo(() => {
  return computeExpensiveValue(input);
}, [input]);

// Memoize callbacks
const handleClick = useCallback(() => {
  doSomething(id);
}, [id]);

// Memoize components
const MemoizedComponent = memo(ExpensiveComponent);
```

### Code Splitting

```typescript
// Lazy load components
const LazyComponent = lazy(() => import('./HeavyComponent'));

function App() {
  return (
    <Suspense fallback={<Loading />}>
      <LazyComponent />
    </Suspense>
  );
}
```

## Testing React Components

```typescript
import { render, screen, fireEvent } from '@testing-library/react';

describe('Button', () => {
  it('should call onClick when clicked', () => {
    const handleClick = jest.fn();
    render(<Button label="Click me" onClick={handleClick} />);

    fireEvent.click(screen.getByText('Click me'));

    expect(handleClick).toHaveBeenCalledTimes(1);
  });
});
```

## File Structure

```
src/
├── components/          # Reusable UI components
│   ├── Button/
│   │   ├── Button.tsx
│   │   ├── Button.test.tsx
│   │   └── index.ts
├── features/            # Feature-specific components
│   └── auth/
│       ├── LoginForm.tsx
│       └── useAuth.ts
├── hooks/               # Custom hooks
├── utils/               # Utility functions
└── types/               # TypeScript types
```
