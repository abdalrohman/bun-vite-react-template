# Project guidance

## Stack

- Use Bun for package management and scripts.
- Use React with TypeScript and Vite.
- Keep the starter lightweight; add dependencies only when the application needs them.

## Workflow

- Start application work in `src/App.tsx`.
- Add tests beside the source they cover using `*.test.ts` or `*.test.tsx`.
- Run `bun run validate` before committing.
- Do not bypass Git hooks or use another package manager.

## Quality

- Biome owns formatting and linting.
- Prefer accessible HTML and explicit user-facing states.
- Derive values during render when possible; reserve effects for external synchronization.
