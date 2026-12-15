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
