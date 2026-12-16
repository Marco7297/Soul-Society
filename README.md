# Soul-Society

An interactive atlas of Soul Society, including a 3D view.

## Deploy to Vercel

Import this repository into Vercel and keep the project root set to the repository
root. The checked-in `vercel.json` installs dependencies from `seireitei-atlas`,
builds the Vite app, publishes `seireitei-atlas/dist`, and serves the API from
`api/[...path].ts`.

To enable the archive API, add these environment variables to the Vercel project:

- `SQL_HOST`
- `SQL_USER`
- `SQL_PASSWORD`
- `SQL_DB_NAME`

Deployments can then be created by Vercel's Git integration or with
`vercel --prod` after authenticating the Vercel CLI and linking the project.

## Deploy to Antideploy

Set the Antideploy application's root directory to `seireitei-atlas`. It builds
with `npm run build` and starts the Express server with `npm start`; the server
serves the Vite app and API on Antideploy's `PORT`. The app uses Antideploy's
Postgres `DATABASE_URL` when present, and applies the tracked Drizzle migration
on startup. Existing `SQL_*` database configuration remains supported.

The suggested address is `https://soul-society.antideploy.app`. Attaching a
custom domain requires a domain you control and must be done from the
application's Domains tab in Antideploy.
