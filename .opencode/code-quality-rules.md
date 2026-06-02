# Code Quality Rules

## General

- No TODOs, FIXMEs, or placeholders in committed code
- No commented-out code blocks
- No console.log / debugger statements (use proper logging)
- No secrets, keys, or credentials in code
- Files must not exceed 500 lines without documented justification
- All imports must be used — no unused imports

## Naming

- Files: kebab-case for config, PascalCase for components/classes, camelCase for utilities
- Functions: camelCase, verbs (getUser, calculateGrade)
- Classes/Components: PascalCase, nouns (AuthService, LoginPage)
- Constants: UPPER_SNAKE_CASE
- Types/Interfaces: PascalCase with `I` prefix for interfaces (optional, per conventions)

## Error Handling

- Every async function must have try/catch or .catch()
- API routes must return proper error responses (status code + message)
- No silent failures — always log or propagate errors

## Testing

- Every function/class must have a unit test
- Every API route must have an integration test
- Tests must pass before commit
- Minimum test coverage: 80%

## Types

- No `any` type unless explicitly justified with a comment
- Use proper TypeScript interfaces/types
- Function signatures must have typed parameters and return types

## Imports

- Group imports: 3rd party → internal → relative
- No circular dependencies
- Prefer named exports over default exports

## PR Standards

- PR title must follow conventional commits: `feat(scope): description`
- PR description must summarize what was implemented
- At least one reviewer (CQM) must approve before merge
