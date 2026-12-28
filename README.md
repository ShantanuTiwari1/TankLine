# Tankline

Tankline is a responsive, browser-based motorcycle fuel mileage ledger. It helps riders track motorcycles, refills, tank-to-tank mileage, fuel costs and running-cost trends.

## Project documentation

**Start here for the full technical and product handoff:** [docs/PROJECT_HANDOFF.md](docs/PROJECT_HANDOFF.md)

The handoff covers:
- Product intent, UX decisions and planned areas
- Frontend architecture and current features
- GitHub repository, branch and pull-request workflow
- Supabase project setup, Google OAuth flow, expected database schema, RLS requirements and migration
- Vercel preview/deployment workflow
- Vehicle catalogue and image licensing
- Demo-data behaviour
- Current status, verification checklist and handoff instructions for another coding agent

## Current stack

- Vanilla HTML, CSS and JavaScript (no frontend framework/build step currently)
- Tailwind CSS via CDN
- Chart.js via jsDelivr
- Google Fonts
- Supabase JS v2 for Google authentication and cloud data
- Supabase Postgres/Data API
- GitHub for source control
- Vercel for hosting and preview deployments

## Run locally

1. Clone the repository.
2. Open `index.html` in a modern browser, or serve the project folder with a simple local static server.
3. Check that `supabase-config.js` contains the correct browser-safe Supabase project URL and publishable key.
4. For Google sign-in, configure the Google provider and allowed redirect URLs in Supabase as described in the project handoff.
5. Apply the SQL migration in `supabase/migrations/` before testing the Supabase-backed motorcycle catalogue and its vehicle metadata columns.

The app can store vehicle and refill data locally. When signed in and the Supabase project is correctly configured, the app loads and saves the authenticated user's vehicles and fuel logs in the cloud.

## Security notes

- A Supabase publishable key may be used in browser code, but database access must be protected by Row Level Security.
- Never commit a Supabase service-role key, database password or Google OAuth client secret.
- Verify the `vehicles` and `fuel_logs` RLS policies before inviting testers.
- The feature branch and draft pull request must be tested on a Vercel preview before merging.

## Repository status

The current development work is on `feature/supabase-google-auth`. Pull request #1 is intentionally a draft and is not merged into `main`. See the handoff document for the current verification checklist and exact status notes.
