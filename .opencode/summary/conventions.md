# Conventions Summary (auto-generated from grill-me-conventions)

## Naming

- Files: kebab-case
- Components: PascalCase
- Functions/variables: camelCase
- DB tables: snake_case, plural
- DB columns: snake_case

## Formatting

- Prettier: single quotes, semicolons, trailing commas, 100 width

## Linting

- ESLint: recommended + @typescript-eslint/strict

## Commits

- Format: type(scope): message
- Types: feat, fix, chore, docs, refactor, test
- Frequency: per logical step, per worker task

## Branching

- Trunk-based with short-lived feature branches
- Naming: feat/description, fix/description

## Pre-commit

- lint-staged: format + lint
- husky: pre-commit hook
