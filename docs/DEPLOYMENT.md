# Deployment guide (free-tier prototype)

## Recommended hosting

- **Frontend:** Cloudflare Pages Free. Build from `frontend`, command `npm install && npm run build`, output directory `dist`.
- **API:** Render free web service from the repository using `backend/Dockerfile`. Free instances may sleep and are not suitable for production SLAs.
- **Database:** Neon Free PostgreSQL. Create a database and copy the connection details into Render environment variables.
- **CI:** GitHub Actions. The included workflow builds the frontend and runs backend tests on pushes and pull requests.

## Configure backend environment

Set in Render:
- `DATABASE_URL` = `jdbc:postgresql://<host>/<database>?sslmode=require`
- `DATABASE_USERNAME`
- `DATABASE_PASSWORD`
- `CORS_ORIGINS` = deployed Cloudflare Pages origin
- `PORT` = `8080` (or use Render's assigned port)

The app runs Flyway migrations at startup. Verify `/api/v1/health` and `/q/health` after deploy.

## Configure frontend

Set `VITE_API_BASE_URL` to the deployed API base URL when API-backed features are implemented. The current prototype is local-state based and does not yet persist user data to the backend.

## Deploy pipeline

1. Push `main` to GitHub.
2. GitHub Actions runs frontend build and backend tests.
3. Connect the repository to Cloudflare Pages; set root directory to `frontend`, build command `npm install && npm run build`, output directory `dist`, and production branch `main`. Cloudflare then builds and deploys on each push.
4. Create a Render Docker web service from the repository, using `backend/Dockerfile` and the `render.yaml` configuration. Enable auto-deploy from `main`.
5. Create Neon PostgreSQL and configure Render secrets.
6. Configure CORS and verify API health.

No provider tokens or passwords belong in Git. Free plan quotas and terms can change; confirm current limits before launch. A real production deployment also needs backups, monitoring, authentication, rate limiting, and authorized retailer/AI provider credentials.
