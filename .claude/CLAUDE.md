# 12 Week Year — Project Conventions

## Stack
- **Framework**: Tauri v2 (Rust backend)
- **Frontend**: React 18 + TypeScript + Vite
- **Styling**: Tailwind CSS v4 (`@tailwindcss/vite` plugin, imported via `@import "tailwindcss"` in App.css)
- **State**: Zustand (slices in `src/store/`)
- **Database**: SQLite via `@tauri-apps/plugin-sql` (loaded in `src/db/index.ts`)
- **Cloud sync**: deferred — all tables include `updated_at` and `deleted_at` for future sync

## Folder layout
```
src/
  components/   shared UI components
  pages/        full-page views
  store/        Zustand slices (one file per domain)
  db/           SQL query helpers (one file per table/domain)
src-tauri/
  src/          Rust source (lib.rs, main.rs)
  migrations/   SQL migration files (0001_initial.sql, etc.)
docs/
  backlog/      PO feature specs (one markdown file per feature)
```

## Naming conventions
- Files: `kebab-case.ts` / `PascalCase.tsx` for components
- Zustand stores: `use{Domain}Store` (e.g. `useGoalStore`)
- DB helpers: `get{Entity}`, `create{Entity}`, `update{Entity}`, `delete{Entity}`
- IDs: `crypto.randomUUID()` — all PKs are TEXT UUIDs

## Database access
All DB calls go through `src/db/index.ts` (`getDb()`). Never import `@tauri-apps/plugin-sql` directly in components — always go through a db helper in `src/db/`.

## Migration files
Add numbered SQL files to `src-tauri/migrations/`. The plugin auto-runs them in order on startup.

## Spec format (PO handoff)
Every feature spec lives in `docs/backlog/{feature-slug}.md` and must have:
- User story
- Acceptance criteria
- Data model changes (new tables or columns)
- ASCII UI sketch

## QA
The user (Steve) does all QA. The developer agent should not write test files unless explicitly requested.

## Do not
- Add comments explaining what code does — name things clearly instead
- Create new abstractions for one-off operations
- Handle errors that can't happen
