# KitchenPilot

AI-assisted pantry, recipe, grocery and weekly meal-planning app for Danish households.

## Repository status

This is the initial runnable MVP scaffold. The web client currently includes a local-first interactive prototype with sample Danish grocery data. The Quarkus API provides health and starter endpoints; live retailer pricing and production AI integrations require provider credentials and commercial data access.

## Stack
- Frontend: React + Vite + TypeScript
- Backend: Java 21 + Quarkus REST + Hibernate ORM/Panache + PostgreSQL
- Database migrations: Flyway
- CI: GitHub Actions
- Deployment target: Cloudflare Pages (frontend), Render (API), Neon (PostgreSQL)

## Run locally

### Frontend
```bash
cd frontend
npm install
npm run dev
```

### Backend
Install Maven 3.9+ then:
```bash
cd backend
mvn quarkus:dev
```

### Database
```bash
docker compose up -d db
```

Set `DATABASE_URL`, `DATABASE_USERNAME`, and `DATABASE_PASSWORD` for the backend. See `.env.example`.

## Important MVP boundaries
- Recipe URL import currently demonstrates the workflow and stores user-confirmed recipe data locally. Production extraction requires a server-side fetcher, structured-data parser, transcript provider and LLM API key.
- Product prices shown in the prototype are explicitly sample data, not live offers. A production retailer adapter must be connected to an authorized Danish price-data provider and expose price timestamps.
- Never put AI, retailer or database secrets in the browser.

## Deployment
- Frontend: connect `frontend` as the Cloudflare Pages project (build command `npm run build`, output `dist`).
- API: deploy `backend` as a Docker web service using `backend/Dockerfile`.
- Database: provision PostgreSQL on Neon and configure the backend environment variables.
- GitHub Actions runs frontend build and backend Maven tests on pushes and pull requests.

See `docs/DEPLOYMENT.md` for the deployment checklist.

## Current implementation status

- Responsive web dashboard: implemented with sample data and local component state.
- Pantry add/search/remove: interactive prototype.
- Recipe collection and ingredient-to-list flow: interactive prototype.
- Weekly planner screen: sample week and budget control.
- Quarkus API: health/config endpoints and initial PostgreSQL/Flyway schema.
- CI workflow: frontend build + backend tests.
- Deployment descriptors and guide: included.

Not yet implemented: account authentication, durable user-specific persistence, real recipe/video extraction, LLM provider calls, live Danish retailer price feed, retailer basket handoff, native iOS/Android builds. The web interface is responsive on mobile, but it is not yet a separately packaged native mobile app. The sample prices are deliberately not represented as live prices.
