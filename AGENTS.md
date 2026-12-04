# Project guidance

## Stack and commands

- Use Bun exclusively for package management and scripts; never use `npm`, `npx`, `yarn`, or `pnpm`.
- Stack: React 19, TypeScript (strict), Vite, Biome, Vitest, Testing Library, and jsdom.
- Use `bun run test` (watch) or `bun run test:run` (single run) for Vitest. Do not run `bun test`—that invokes Bun's native runner instead of Vitest.
- Run `bun run validate` (`lint`, `typecheck`, `test:run`, `build`) after changes and fix every issue before claiming work is done.
- Do not bypass Git hooks, linter rules, or type checks (`--no-verify`, `-n`, `HUSKY=0`, `biome-ignore` without justification).
- Keep dependencies minimal: add a package only when the application genuinely needs it and never for trivial utilities.

## Architecture and scope

- Start application work in `src/App.tsx`; keep edits minimal, modular, and scoped to the request.
- Extract pure business logic, parsers, and state transitions into plain `.ts` modules so they are easy to test without DOM overhead.
- Keep components focused and single-responsibility. Split large views or unrelated state instead of building monolithic components.
- Avoid speculative abstractions, premature wrappers, unused exports, commented-out code, and leftover `console.log` statements.

## TypeScript anti-slop rules

- Never use `any`, double casts (`as unknown as T`), non-null assertions (`!`), or `@ts-ignore`. Use `@ts-expect-error` only with a concrete explanation when strictly unavoidable.
- Validate untrusted boundaries (`fetch` responses, `JSON.parse`, `localStorage`, URL params) with type guards or schema parsing instead of blind casts.
- Handle `undefined` from indexed lookups (`noUncheckedIndexedAccess`) explicitly instead of asserting non-null.
- Keep imports clean and use `import type` for type-only imports (`verbatimModuleSyntax`).

## React 19 anti-slop rules

- Derive values during render; never sync props or computed state through `useEffect` + `useState`.
- Reserve `useEffect` strictly for external synchronization (DOM APIs, subscriptions, network requests with `AbortController` cleanup).
- Use React 19 APIs natively: pass `ref` directly as a prop (no `forwardRef`), render `<Context>` directly (no `<Context.Provider>`), and use `useActionState`/`useOptimistic`/`useFormStatus` for form mutations when appropriate instead of manual loading/error boilerplate.
- Do not add speculative `useMemo` or `useCallback` wrappers unless profiling or an effect dependency requires referential stability.
- Use semantic, accessible HTML (`<button>`, `<a href>`, `<label>`, landmarks, headings). Never build clickable `<div>`s or suppress a11y diagnostics.

## UI, state, and error handling

- Model explicit user-facing states (loading, empty, error, success). Fail loudly on unexpected errors; never swallow errors in empty `catch` blocks or silently substitute fake fallback data.
- Follow the project's CSS custom properties and visual direction. Avoid generic AI UI clichés (purple-on-white marketing gradients, pill badges on every element, nested filler cards, decorative status telemetry).
- Preserve keyboard accessibility (`:focus-visible`) and `prefers-reduced-motion`.

## Testing discipline

- Co-locate tests beside the files they cover using `*.test.ts` or `*.test.tsx`.
- Query elements by accessible roles and labels (`getByRole`, `getByLabelText`) and assert user-visible behavior, not internal implementation details.
- Never weaken assertions, skip failing tests, or mock away the behavior under test to get a green run.
