# Repository instructions

## Project overview

- This is a Vite + React 19 + TypeScript application for an interactive Soul Society atlas.
- The React application lives in `seireitei-atlas/`.
- `api/[...path].ts` exposes the shared Express app for Vercel serverless deployment.
- `server.ts` under `seireitei-atlas/` provides local development and production serving.
- PostgreSQL access uses Drizzle ORM and `pg`; Firebase Authentication validates browser users on the API.
- The build and deployment root is the repository root. Vercel configuration is in `vercel.json`.

## Working with the repository

- Read the relevant source and existing call sites before changing shared types or context APIs.
- Keep changes scoped to the requested feature. Preserve unrelated working-tree changes.
- Do not commit generated credentials or secrets. `.env`, `.env.local`, and credential-bearing files must remain local.
- Do not regenerate or hand-edit `seireitei-atlas/dist/` unless the task explicitly changes deployment assets. The normal build creates this directory.
- Large media and 3D assets belong in `seireitei-atlas/public/` or `seireitei-atlas/src/assets/` according to how existing code imports or references them.

## Setup and validation

- Use Node.js 22.12 or newer.
- Install dependencies with `npm ci --prefix seireitei-atlas` when dependencies must be installed from the lockfile.
- Run the app locally from the repository root with `npm run dev --prefix seireitei-atlas`.
- Build with `npm run build` from the repository root. This invokes `npm run build --prefix seireitei-atlas`.
- Run the TypeScript check with `npm run lint --prefix seireitei-atlas`.
- There is currently no automated test script in `seireitei-atlas/package.json`; do not claim tests passed unless a test command was added and run.
- After a source change, run the smallest relevant validation and then `npm run build` if the change affects the application.
- Treat existing Vite build chunk-size warnings as warnings unless the task specifically addresses bundle size.

## Code conventions

- Use TypeScript and existing React function-component patterns.
- Prefer small, focused components and existing contexts over introducing new state systems.
- Keep JSX in `.tsx` files and use semantically named, typed props and callback parameters.
- Preserve existing import style and module resolution behavior, including TypeScript `.ts`/`.tsx` extensions where already used.
- Use `@/` only consistently with the current alias configuration; for local modules, follow nearby import patterns.
- Keep UI behavior accessible: use real buttons or links, stable labels, keyboard-accessible controls, and visible focus states.
- Preserve responsive behavior and existing animation/3D patterns. Check both desktop and compact layouts when changing layout components.
- Do not add unused dependencies or scripts. Use existing libraries for animation, Three.js, icons, and styling unless the request requires a change.

## API and authentication

- Shared API implementation lives in `seireitei-atlas/server.ts`; export changes must remain compatible with `api/[...path].ts`.
- All `/api` archive mutations and reads require Firebase ID-token authentication through `requireAuth`.
- Browser API calls should continue through `AuthContext` and its fresh-token `authorizedFetch` helper.
- Keep user-owned database operations scoped by `userUid`; never trust a client-provided UID.
- Preserve request validation and length limits for profile fields, bookmarks, and field notes.
- Keep server errors handled with JSON responses and explicit HTTP status codes.
- PostgreSQL environment variables are `SQL_HOST`, `SQL_USER`, `SQL_PASSWORD`, and `SQL_DB_NAME`.
- Firebase configuration is in `seireitei-atlas/firebase-applet-config.json`; do not replace or expose credentials.

## Database conventions

- Schema definitions live in `seireitei-atlas/src/db/schema.ts`.
- Database queries belong in repository modules such as `archiveRepository.ts` and `users.ts`, not directly in route handlers or React components.
- Use Drizzle query builders and existing table/relationship definitions.
- Preserve cascade and unique constraints when extending the schema.
- Add schema changes in the smallest coherent set and document any migration or environment setup required by the repository.

## UI and 3D

- Main application composition starts in `seireitei-atlas/src/App.tsx`; global mounting and providers are in `main.tsx`.
- Authentication state is provided through `seireitei-atlas/src/contexts/AuthContext.tsx`.
- Three.js rendering and scene setup are isolated under `seireitei-atlas/src/three/`.
- Reuse existing lore, location, character, Kido, and Zanpakuto data modules instead of duplicating static content.
- Keep visual changes consistent with the project's existing dark, atmospheric Soul Society design and Tailwind/CSS conventions.
- Avoid unnecessary re-renders and recreate Three.js resources only when their scene dependencies change.
