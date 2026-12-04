# Bun + Vite + React template

A small, production-ready starting point for React applications. It keeps the app surface easy
to replace while providing the quality checks and agent guardrails that should not be rebuilt for
every project.

## Included

- Bun package management and scripts
- Vite, React 19, and strict TypeScript
- Biome formatting, import organization, and React/type-aware anti-slop linting
- Vitest, Testing Library, and jsdom with automatic DOM and mock cleanup
- Husky and lint-staged pre-commit checks
- GitHub Actions validation
- Shared `AGENTS.md` anti-slop guidance (imported by `CLAUDE.md`) plus Claude Code and Codex hooks
- VS Code recommendations and save actions for Biome

## Start a project

Use the **Use this template** button on GitHub, then run:

```bash
bun install
bun dev
```

Open the local URL printed by Vite and start in [`src/App.tsx`](src/App.tsx).

## Commands

| Command             | Purpose                                                        |
| ------------------- | -------------------------------------------------------------- |
| `bun dev`           | Start the Vite development server                              |
| `bun run build`     | Type-check and create a production build                       |
| `bun run preview`   | Preview the production build                                   |
| `bun run typecheck` | Run TypeScript checks                                          |
| `bun run lint`      | Check formatting, imports, and lint rules                      |
| `bun run format`    | Apply Biome formatting and safe fixes                          |
| `bun run test`      | Run Vitest in watch mode (do not use `bun test`)               |
| `bun run test:run`  | Run Vitest once                                                |
| `bun run validate`  | Run all required checks (`lint`, `typecheck`, `test`, `build`) |

## Customize

1. Replace the starter markup in `src/App.tsx`.
2. Replace the base styles in `src/App.css` and `src/index.css`.
3. Update the page title and metadata in `index.html`.
4. Add only the libraries the application actually needs.

The template intentionally does not prescribe routing, state management, UI components, or data
fetching. Those choices stay application-specific.
