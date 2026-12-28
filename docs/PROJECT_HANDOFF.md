# Tankline — Project & Technical Handoff

**Document status:** Living project record  
**Last updated:** 29 December 2026  
**Last documented:** 27 December 2026  
**Repository:** [ShantanuTiwari1/TankLine](https://github.com/ShantanuTiwari1/TankLine) (private)  
**Active working branch:** `feature/supabase-google-auth`  
**Current pull request:** [PR #1 — Add Google sign-in and Supabase cloud sync](https://github.com/ShantanuTiwari1/TankLine/pull/1)  
**Deployment workflow:** Vercel preview deployments from GitHub changes

> This document separates (1) facts verified in the current repository/PR, (2) setup decisions and steps recorded in our project work, and (3) items that still need confirmation in the provider dashboards. It deliberately does not invent dashboard settings or claim that an unverified configuration has been completed.

---

## 1. Product overview and intent

Tankline is a browser-first motorcycle fuel mileage ledger. The goal is to make it easy for a rider to record every refill and understand the real-world running cost and fuel efficiency of each motorcycle.

### Product principles and decisions

- **Web app first.** Keep Tankline as a responsive website/PWA direction; do not build native iOS or Android apps at this stage.
- **Keep operating costs close to zero.** Use the free tiers of GitHub, Vercel and Supabase while validating the product. Reconsider paid services only when usage or recurring revenue justifies them.
- **Keep the current stack simple.** The existing app is vanilla HTML, CSS and JavaScript. Do not introduce React or a build system without a clear reason.
- **Personal ledger first.** Accurate refill logging, mileage calculations, history and export are the core product. Community, gear and fuel-deal concepts are future areas, not active features yet.
- **Allow guest/local use and signed-in cloud use.** Browser localStorage is used for local preferences and the pre-cloud experience; authenticated users can load and sync their vehicle and fuel-log records through Supabase.
- **Make test data safe.** A user should be able to load and clear a sample ride without confusing it with their real motorcycle or real refills.
- **Design should feel considered and human.** The visual direction moved away from a generic orange dashboard toward an editorial, paper/notebook-inspired interface with restrained colors, legible data and subtle hand-drawn cues.
- **Do not overbuild.** Features that are not ready should be honestly labelled Coming Soon rather than presented as working functionality.

### Product areas currently represented in the UI

1. **Overview** — key mileage and cost metrics, trend chart and sample-data controls.
2. **Ledger** — refill history for the active vehicle.
3. **Vehicles** — add, edit, switch and remove motorcycles.
4. **Fuel Deals** — currently a Coming Soon placeholder.
5. **Community** — currently a Coming Soon placeholder.
6. **Gear** — currently a Coming Soon placeholder.

---

## 2. Current technical architecture

| Layer | Technology | Current role |
|---|---|---|
| Frontend | Vanilla HTML, CSS, JavaScript | Entire browser application and application logic |
| Styling | Tailwind CSS CDN + custom CSS | Layout, utility styling and theme system |
| Charts | Chart.js 4.4.4 via jsDelivr | Mileage trend visualisation |
| Fonts | Google Fonts | DM Sans, IBM Plex Mono and Caveat in the refreshed design |
| Authentication | Supabase Auth | Google OAuth sign-in and sign-out |
| Database/API | Supabase Postgres + Data API | Cloud storage for user vehicles and fuel logs; public vehicle catalogue |
| Source control | Git + GitHub | Private source repository, branches, commits and pull request review |
| Hosting/deployment | Vercel | Hosting and preview deployment workflow linked to GitHub |

### Runtime loading

The current `index.html` loads browser dependencies from CDNs:
- Tailwind CSS from `https://cdn.tailwindcss.com`
- Supabase JS v2 from jsDelivr
- Chart.js 4.4.4 from jsDelivr
- Google Fonts stylesheets

There is no npm build step documented in the current README. The app is currently a static browser application centred on `index.html` and `supabase-config.js`.

### Main repository files

- `index.html` — application markup, styles, UI and JavaScript logic.
- `supabase-config.js` — browser-safe Supabase project URL and publishable key configuration.
- `supabase/migrations/20261227_vehicle_catalog.sql` — SQL migration for the motorcycle catalogue and vehicle metadata columns.
- `README.md` — currently contains the original minimal project description and local-run instructions. It has not yet been expanded to match the current implementation.

---

## 3. Git and GitHub work

### Repository and branch workflow

- Repository: `ShantanuTiwari1/TankLine`
- Visibility: private
- Main integration branch: `main`
- Working branch: `feature/supabase-google-auth`
- Pull request: [#1](https://github.com/ShantanuTiwari1/TankLine/pull/1)
- PR base: `main`
- PR head: `feature/supabase-google-auth`
- PR state at the time this document was prepared: **open, draft, not merged**
- Latest verified PR head: `7cf919c749840dc7a8e0a1fb13960f067abe43c6`
- The PR is intentionally kept as a draft so the preview can be tested before merging.

### Work committed on the feature branch

The branch contains 14 commits according to the current PR metadata. The important feature milestones recorded during this work are:

| Commit | Work |
|---|---|
| `dc8dbe1fba4817507e844bbf84d26119f5ab2460` | Editorial/paper-inspired design refresh, theme refinements, account-menu UI and Fuel Deals placeholder |
| `5a955d517c35aa31830ee53dd2a5ad460b3e8af0` | Separate sample-data load/clear controls; Community and Gear Coming Soon sections |
| `4442609289bc2cb5d6b7d7ce36b4160e604609b6` | Selectable motorcycle catalogue and licensed Hunter 350 image |
| `1ffc590770eacc2907a74e2018f40fa8e1ef9391` | Supabase SQL migration for vehicle catalogue and vehicle metadata |
| `4775f4991fabd2a671bd5c46bbee6ea226f99369` | Connect the bike picker to the Supabase catalogue, retaining a local fallback |
| `c918a015df4aa4afe75377a74632eb66771fb085` | Display catalogue photos in the garage and sequence sample-data cloud cleanup |
| `7cf919c749840dc7a8e0a1fb13960f067abe43c6` | Grant public read access to active catalogue rows |

The PR metadata reports 14 commits, 3 changed files, 530 additions and 64 deletions at the latest verified snapshot. These are PR-level totals, not a claim that the whole project contains only three files.

### Git workflow for future work

1. Make changes on a feature branch, not directly on `main`.
2. Commit changes with a clear message describing the user-visible or technical change.
3. Push the branch to GitHub.
4. Let Vercel generate/update a preview deployment for the branch or PR.
5. Test the preview, including sign-in, data access and mobile layout where relevant.
6. Keep the PR in draft until the feature is tested and the database/auth configuration is confirmed.
7. Merge only after review and verification.

The exact local Git installation, SSH-vs-HTTPS remote setup, Git user identity and credential configuration were not captured in the project record. Do not assume those settings; inspect the developer's machine if reproducing the environment.

---

## 4. Supabase project and configuration

### Project facts currently recorded

- A Supabase project was created for Tankline.
- Project region: **Mumbai**.
- Project URL in the current browser configuration: `https://wnabtnxbdasbbagjkate.supabase.co`.
- Supabase Data API was enabled.
- During project setup, the option to automatically enable API access for newly created tables was left unchecked.
- The browser application uses the Supabase JavaScript client v2.
- A browser-safe publishable key is configured in `supabase-config.js`. The actual key is intentionally not reproduced in this document.

### Browser configuration file

`supabase-config.js` exposes:

- `url` — the Supabase project URL.
- `publishableKey` — the Supabase publishable key intended for browser use.

The file defines `window.TANKLINE_SUPABASE_CONFIG`, which is read by `index.html` before creating the Supabase client.

**Security rule:** the publishable/anon key is designed to be exposed in a browser, but it does not replace database security. Row Level Security (RLS) must protect user data. Never put a Supabase `service_role` key, database password, secret API key or OAuth client secret in `index.html`, `supabase-config.js`, or any other browser-delivered file.

### Supabase Auth and Google sign-in

The app calls Supabase Auth with Google as the OAuth provider:

- Sign-in uses `supabaseClient.auth.signInWithOAuth({ provider: 'google', options: { redirectTo: window.location.origin } })`.
- The account menu displays the user's name/email and profile image when supplied by Google.
- The menu includes a Manage Google Account link and a sign-out action.
- Sign-out uses `supabaseClient.auth.signOut()`.
- The app listens for session changes with `supabaseClient.auth.onAuthStateChange()` and also checks the existing session with `getSession()`.

#### Google Cloud Console / OAuth client — configuration record and verification checklist

The project work included setting up Google OAuth as the identity provider for Supabase. The current code confirms that the app asks Supabase to use the Google provider. However, the exact Google Cloud project name, OAuth client ID, consent-screen publishing state, authorized JavaScript origins and redirect URI values were not captured in the repository. Treat the following as the setup/verification checklist rather than proof that each dashboard field has been checked:

1. In Google Cloud Console, select the Google Cloud project used for Tankline.
2. Configure the OAuth consent screen with the application name, support contact and the required user-facing details.
3. Create or use an OAuth 2.0 Client ID of type **Web application**.
4. In the OAuth client, add the relevant Tankline website origins as Authorized JavaScript origins when required by the deployment setup.
5. Add the Supabase Auth Google callback URL as an Authorized redirect URI. Copy the exact callback URL displayed in Supabase's Google provider settings; do not guess or substitute the Vercel URL for the Supabase callback.
6. In Supabase Dashboard → Authentication → Providers → Google, enable Google and enter the OAuth Client ID and Client Secret from Google Cloud.
7. In Supabase Dashboard → Authentication → URL Configuration, set the production Site URL and add the required Vercel preview/local development redirect URLs to the allowed redirect URL list.
8. Test both sign-in and sign-out on the Vercel preview and production domain.

Keep the Google OAuth client secret in Supabase provider configuration only. Do not commit it to Git.

### Supabase data tables expected by the current application

The current JavaScript expects these existing user-data tables and columns:

**`public.vehicles`**
- `id`
- `user_id`
- `name`
- `registration_no`
- `tank_capacity)
- Added by the new migration: `catalog_id`, `image_url`
- The code also expects a `created_at` field for ordering cloud vehicles.

**`public.fuel_logs`**
- `id`
- `user_id`
- `vehicle_id`
- `refill_date`
- `odometer_km`
- `litres`
- `price_per_litre`
- `total_paid`
- `note`

The app uses the current schema names above when reading and writing records. If the live database schema differs, reconcile the schema and application code deliberately rather than renaming columns blindly.

### Row Level Security (important)

The app sends the signed-in user's Supabase Auth user ID as `user_id` when it writes vehicle and fuel-log rows. It filters deletions by the current user's ID. This does **not** make the database secure by itself.

RLS policies must ensure that an authenticated user can only select, insert, update and delete rows where `user_id = auth.uid()` for both `vehicles` and `fuel_logs`. Verify the policies in the Supabase dashboard or with SQL before inviting testers. Do not assume they are configured merely because OAuth sign-in succeeds.

The draft PR's own testing notes explicitly call out confirmation of RLS and Data API table access as pre-merge requirements. Their final live-dashboard state was not verified while preparing this document.

### Cloud sync behaviour in the code

- When signed in, the app loads the user's `vehicles` and `fuel_logs` from Supabase.
- Vehicle and fuel-log records are upserted with the current user's ID.
- Writes are serialised through a `cloudSaveQueue` promise chain to avoid overlapping whole-state saves.
- Deleting a log or vehicle issues a user-scoped delete.
- The app filters loaded logs so they only remain if their associated vehicle exists.
- The active vehicle is restored if it still exists; otherwise the first available vehicle is selected.
- On sign-out, the current in-memory vehicle/log state is cleared and the local data key is reset to an empty state.

### Local-to-cloud migration behaviour

When a user signs in and Supabase returns no vehicles and no fuel logs, the app checks the existing localStorage data. If local vehicles exist:

1. It generates new UUIDs for the cloud vehicle rows.
2. It maps old local vehicle IDs to the new cloud IDs.
3. It inserts the vehicles with the authenticated user's ID.
4. It migrates only fuel logs whose vehicle IDs were mapped.
5. It generates new UUIDs for migrated fuel-log records.
6. The cloud records are then loaded back into the app.

This migration is guarded so it only runs when the account has no remote vehicle/log data. The current implementation does not claim to merge arbitrary local data into an account that already has cloud records.

---

## 5. Vehicle catalogue and image licensing

### Why this was added

The Add Bike flow originally depended on manually typing the bike name and tank capacity. We decided to move toward a searchable/selectable catalogue so common motorcycles can be selected consistently, with a photo and default tank capacity where available. Users must still be able to add a motorcycle that is not listed.

### Current implementation

- The catalogue is initially seeded in the frontend with a Royal Enfield Hunter 350 fallback entry.
- During Supabase initialization, the app tries to load active rows from `vehicle_catalog`, ordered by make and model.
- If the catalogue query succeeds and returns rows, it replaces the in-memory fallback catalogue.
- If the query fails or is unavailable, the built-in Hunter 350 entry remains available.
- The Add Bike form has a motorcycle selector and a **My bike is not listed** option.
- Selecting a catalogue item fills the display name and, if the tank field is empty, its tank capacity.
- A preview displays the catalogue image and a photo-credit/source link.
- Vehicle records retain `catalogId` and `imageUrl`; the cloud mapping stores them as `catalog_id` and `image_url`.
- The garage/vehicle list can display the selected vehicle image.

### Current seeded motorcycle

- Make/model: Royal Enfield Hunter 350
- Display name: Royal Enfield Hunter 350
- Engine capacity in catalogue row: 349 cc
- Tank capacity: 13.00 L
- Catalogue ID: `royal-enfield-hunter-350`

### Image source and licence

The Hunter 350 image currently referenced is hosted by Wikimedia Commons:

- File page: https://commons.wikimedia.org/wiki/File:Hunter_350_side_view_India_Model.png
- Image author/credit recorded in the migration: Pintu dasaundhi / Wikimedia Commons
- Licence recorded: **CC BY-SA 4.0**

This is a Creative Commons Attribution-ShareAlike licence, not public domain. Preserve attribution and comply with the share-alike terms when using or adapting the image. Re-check the file page before changing how the image is distributed or adapted.

### SQL migration committed

File: `supabase/migrations/20261227_vehicle_catalog.sql`

The migration:

1. Creates `public.vehicle_catalog` if it does not already exist.
2. Adds catalogue metadata fields: ID, make, model, display name, engine CC, tank capacity, image URL, source URL, credit, licence, active flag and creation timestamp.
3. Enables RLS on `vehicle_catalog`.
4. Creates a public read policy restricted to rows where `active = true`.
5. Grants SELECT on the catalogue to `anon` and `authenticated`.
6. Inserts/updates the Royal Enfield Hunter 350 catalogue row.
7. Adds `catalog_id` and `image_url` columns to `public.vehicles`; `catalog_id` references `vehicle_catalog(id)`.

**Important operational note:** the SQL file being committed to Git does not automatically run it in Supabase. The migration must be run in Supabase SQL Editor (or later through a controlled migration workflow) before testing the catalogue-backed database fields. The live execution status of this migration was not verified when this document was written.

---

## 6. Sample ride / demo data

### Why it exists

A new tester should be able to explore the dashboard and understand the mileage calculations without first entering their own motorcycle and refill history. At the same time, demo records must be clearly distinguishable and removable without deleting real records.

### Current sample dataset

The demo vehicle uses a fixed ID:

- Vehicle ID: `veh-sample-hunter350`
- Name: `Royal Enfield Hunter 350 · Demo`
- Registration: `DEMO ONLY`
- Tank capacity: 13 L
- Catalogue ID: `royal-enfield-hunter-350`

It inserts three fixed sample log IDs:

| ID | Date | Odometer | Litres | Rate | Total | Meaning |
|---|---:|---:|---:|---:|---:|---|
| `log-sample-1` | 2026-10-01 | 1,200 km | 8.0 L | ₹104.50/L | ₹836.00 | Baseline |
| `log-sample-2` | 2026-10-11 | 1,515 km | 9.0 L | ₹104.50/L | ₹940.50 | 315 km since previous entry |
| `log-sample-3` | 2026-10-21 | 1,844 km | 8.8 L | ₹105.00/L | ₹924.00 | 329 km since previous entry |

These are illustrative demo values, not actual transactions or verified real-world fuel records.

### Load demo behaviour

- Removes any older copy of the demo vehicle/logs first, preventing duplicate sample entries.
- Adds the fixed demo vehicle and three demo logs.
- Switches the active vehicle to the demo bike.
- Resets the date filter to All Time.
- Saves and redraws the UI.
- The toast tells the user that their own records are untouched.

### Clear demo behaviour

- Removes only the known demo vehicle ID and log IDs beginning with `log-sample-`.
- Selects another existing vehicle if the demo vehicle was active.
- Saves and redraws local state.
- For a signed-in user, waits for the queued cloud save to finish, then deletes the demo log rows and demo vehicle from Supabase.
- It does not call the full account data reset function.

The separate full reset action is distinct and clears all vehicle and fuel-log data for the signed-in user. Do not confuse **Clear demo** with the full reset control.

---

## 7. Design and user experience changes

The visual refresh was driven by feedback that the initial interface looked too generic and too orange. The chosen direction is a more restrained notebook/field-ledger feel.

### Design decisions implemented

- Paper-like warm off-white background with subtle horizontal ruled lines.
- DM Sans for general interface text.
- IBM Plex Mono for odometer, litres, mileage and other numeric/tabular values.
- Caveat used sparingly for a handwritten accent/kicker.
- Teal/graphite/brass/green palette rather than orange as the dominant accent.
- Four theme options remain available:
  - Paper
  - Charcoal
  - Tarmac
  - Sage
- More deliberate spacing and a narrower editorial content width.
- Light borders, restrained shadows and slightly squared corners.
- Account controls remain accessible in the header; the account menu shows identity details and sign-out when signed in.
- Coming Soon cards use the same paper/notebook visual language.

The original CSS remains in the file, with the newer design-refresh CSS layered after it. If the design system is refactored later, consolidate duplicate/overridden styles carefully and preserve the current visual behaviour.

---

## 8. Existing app features and calculation behaviour

### Vehicle management

- Add a motorcycle from the catalogue or choose the custom-bike option.
- Edit an existing motorcycle.
- Store registration number and tank capacity.
- Switch the active motorcycle.
- Delete a motorcycle and its associated logs.

### Refill entry

The refill form captures:

- Motorcycle
- Date
- Odometer reading
- Fuel quantity in litres
- Price per litre
- Total amount paid
- Optional note/pump information

The form keeps total paid and price per litre in sync when the user edits either value (using litres as the conversion basis). It also shows the previous odometer reading and warns if a new reading is lower than the previous entry for that date.

### Mileage calculation

- Logs are grouped by vehicle and sorted by date, then odometer.
- The first log is treated as a baseline and does not have a tank-to-tank mileage value.
- For later entries, distance delta is the current odometer minus the previous odometer.
- Segment mileage is distance delta divided by litres in the current refill.
- A segment is valid only when distance and litres are positive.
- The overview computes average/last mileage and cost/usage metrics from the selected date-filtered logs.

### Overview metrics recorded in the UI

- Average mileage (km/L)
- Latest mileage and change indicator
- Total fuel consumption
- Total distance travelled
- Total fuel cost
- Cost per kilometre
- Kilometres per day
- Average fuel rate per litre
- Cost per day
- Mileage trend chart

### Filters and exports

- All Time
- Last 30 Days
- This Month
- Custom date range
- CSV export of the filtered ledger
- Print stylesheet and browser print/PDF flow

### Local preferences

The code stores these separately in localStorage:

- Vehicle and fuel-log state: `tankline_mileage_ledger_v2`
- Theme: `tankline_mileage_theme_v2`
- Fuel partner links: `tankline_partner_links_v1`

Theme and partner checkout preferences remain browser-local rather than cloud-synced. This was an intentional boundary in the current PR description.

---

## 9. Vercel hosting and deployment

### What is known

- A Vercel project for Tankline exists.
- The GitHub PR workflow is producing Vercel deployment checks.
- The latest verified check for commit `7cf919c749840dc7a8e0a1fb13960f067abe43c6` was **success**.
- The check linked to this Vercel deployment page: https://vercel.com/tank-line/tankline/CyxnvwUSkwxyUDwtsuovbz1qJqZr
- PR changes are intended to be tested on a Vercel preview before merging.

### What still needs dashboard confirmation

The exact Vercel production domain, project settings, GitHub installation scope, production branch selection, build settings, environment variables and deployment protection settings were not captured in the repository evidence available for this document.

For the current static app, verify in Vercel:

1. The correct GitHub repository is connected.
2. The production branch is `main`.
3. The feature branch/PR generates Preview deployments.
4. No build command or output directory is incorrectly configured for this no-build static project. Confirm Vercel's detected framework/output settings rather than inventing a custom build step.
5. The preview and production URLs are included in Supabase Auth's allowed redirect URL list.
6. The app loads `supabase-config.js` successfully on both preview and production domains.
7. Test the OAuth round-trip on the actual preview domain.

**Plan/cost decision:** keep Vercel on the free/Hobby tier while validating the project, but review Vercel's current plan terms before any commercial launch. Do not assume a free plan is automatically suitable for every commercial use case.

---

## 10. Current status snapshot

| Area | Status |
|---|---|
| Vanilla frontend baseline | Present in repository |
| Paper-inspired design refresh | Committed on feature branch |
| Theme selector | Paper, Charcoal, Tarmac, Sage |
| Overview, Ledger and Vehicles | Implemented in frontend |
| CSV and print/PDF flow | Implemented in frontend |
| Google sign-in/out code | Implemented in feature branch |
| Supabase browser config | Present in feature branch |
| Cloud vehicle/log load and save code | Implemented in feature branch |
| Local-to-cloud first-login migration | Implemented in feature branch |
| Vehicle catalogue UI | Implemented with Hunter 350 fallback |
| Supabase vehicle catalogue SQL | Committed; live execution needs confirmation |
| Hunter 350 image attribution | Recorded in SQL and UI |
| Demo load/clear | Implemented in feature branch |
| Fuel Deals | Coming Soon |
| Community | Coming Soon |
| Gear | Coming Soon |
| GitHub PR #1 | Open, draft, not merged |
| Latest Vercel check | Success for the recorded head commit |
| Supabase RLS for vehicles/fuel_logs | Must be verified in dashboard |
| Google Cloud OAuth client settings | Must be verified in dashboard |
| Supabase Google provider secrets/settings | Must be verified in dashboard |
| Supabase Auth URL allow-list | Must be verified for preview and production |
| End-to-end preview test | Still required before merge |

---

## 11. Pre-merge and tester-readiness checklist

### Supabase

- [ ] Confirm Google provider is enabled in Supabase Auth.
- [ ] Confirm the Google OAuth Client ID/secret are configured in Supabase.
- [ ] Confirm Site URL and allowed redirect URLs include the Vercel preview and production URLs.
- [ ] Confirm the `vehicles` table exists with the columns expected by the code.
- [ ] Confirm the `fuel_logs` table exists with the columns expected by the code.
- [ ] Confirm RLS is enabled on both user-data tables.
- [ ] Confirm SELECT/INSERT/UPDATE/DELETE policies are scoped to `auth.uid() = user_id`.
- [ ] Run `supabase/migrations/20261227_vehicle_catalog.sql` in SQL Editor if it has not already been run.
- [ ] Confirm the catalogue can be read anonymously and by authenticated users, but only active rows are visible.
- [ ] Confirm no service-role key or database password is present in the frontend or Git history.

### Vercel and browser tests

- [ ] Open the latest PR preview URL.
- [ ] Confirm the page loads without console errors.
- [ ] Test Google sign-in and sign-out.
- [ ] Test a new account with no cloud data.
- [ ] Test local-to-cloud migration with a test account that has local records and no remote records.
- [ ] Add/edit/delete a motorcycle.
- [ ] Add/edit/delete a refill.
- [ ] Refresh and confirm records persist.
- [ ] Sign out and confirm one account's records are not displayed to a signed-out user.
- [ ] Test on a second browser/device to confirm cloud data is account-based.
- [ ] Load the sample ride, inspect calculations, clear it and confirm personal records remain.
- [ ] Test catalogue selection, custom-bike entry, photo preview and garage image.
- [ ] Test all four themes and mobile layout.
- [ ] Test CSV export and print/PDF.
- [ ] Confirm Coming Soon pages are clearly placeholders.
- [ ] Only then mark the PR ready for review and merge.

Use a dedicated test Google account and test records. Do not use another person's real personal fuel/vehicle data for testing.

---

## 12. Known limitations and things not to assume

1. **RLS is the critical gate.** Successful OAuth does not prove that user records are isolated. Verify database policies before testers use the app.
2. **The migration file is not the migration execution.** Committing SQL does not run it in Supabase.
3. **The app is still a single-file frontend.** The application logic is largely in `index.html`; modularisation has not been done.
4. **Catalogue coverage is tiny.** Only Hunter 350 is seeded so far. The data model supports a larger catalogue, but more makes/models and licensed images still need sourcing.
5. **No live fuel-deal integration exists.** Fuel Deals is a placeholder.
6. **No community backend exists.** Community is a placeholder.
7. **No gear commerce/recommendation feature exists.** Gear is a placeholder.
8. **The demo values are illustrative.** They are not actual refills or a benchmark for the real Hunter 350.
9. **Local preferences are not cloud synced.** Theme and partner checkout links are stored in localStorage.
10. **The current PR is not merged.** Do not describe the feature branch as the production release.
11. **Provider dashboard state is only partially documented.** Verify Google Cloud, Supabase Auth, RLS and Vercel settings directly before making changes.
12. **No native application is planned at this stage.** Keep the product responsive and web/PWA-oriented.

---

## 13. Suggested next development sequence

1. Finish and record Supabase Google provider, URL allow-list and RLS verification.
2. Run the catalogue migration and verify its tables/columns/policies.
3. Test the latest Vercel preview end-to-end with a test account.
4. Fix any issues found in the preview; keep changes on the feature branch.
5. Update this document when dashboard settings or schema change.
6. Once stable, merge PR #1 into `main`.
7. Expand the motorcycle catalogue with verified technical data and properly licensed images.
8. Improve onboarding and first-refill guidance based on tester feedback.
9. Only after the core ledger is reliable, revisit Fuel Deals, Community and Gear.

---

## 14. Handoff brief for another coding agent (e.g. Antigravity)

Use this section as the starting prompt/context when asking another agent to continue Tankline.

### Project goal

Continue Tankline, a responsive browser-based motorcycle fuel mileage ledger. Preserve the current simple vanilla HTML/CSS/JS architecture unless a concrete requirement justifies changing it. Keep the product web/PWA-first. Avoid paid services and unnecessary frameworks while the project is being validated.

### Repository state

- Private repo: `ShantanuTiwari1/TankLine`
- Working branch: `feature/supabase-google-auth`
- PR #1 is open and draft; it is not merged.
- Read this document and inspect the current branch before changing code.
- Do not assume the contents of `main` match the feature branch.

### Existing stack

- Static frontend in `index.html`
- Browser config in `supabase-config.js`
- Supabase JS v2, Supabase Auth Google OAuth, Postgres/Data API
- Chart.js, Tailwind CDN, Google Fonts
- Vercel deployment previews from GitHub

### Preserve these behaviours

- Vehicle-specific refill history and tank-to-tank mileage calculation.
- Overview metrics, date filters, chart, CSV and print/PDF.
- Add/edit/delete/switch vehicles and refill entries.
- Four themes and the paper-inspired visual system.
- Google sign-in/out and account UI.
- Per-user cloud data isolation via RLS.
- First-login local-to-cloud migration behaviour.
- Vehicle catalogue fallback and custom-bike option.
- Sample ride with dedicated load/clear operations that do not delete user records.
- Fuel Deals, Community and Gear remain clearly marked Coming Soon until actually implemented.

### Safety constraints

- Never expose a Supabase service-role key, database password or Google OAuth client secret in frontend code or Git.
- Do not weaken RLS to make a UI query work.
- Do not change database column names without checking all frontend mappings and existing data.
- Do not delete or overwrite user data as part of a demo reset.
- Do not merge the draft PR without explicit owner approval and successful end-to-end testing.
- Keep new work on a feature branch and use Vercel preview deployments.
- Preserve image attribution and licence terms; do not add random scraped images.

### First actions for the next agent

1. Read `index.html`, `supabase-config.js`, this handoff and the SQL migration.
2. Inspect PR #1 and current branch head.
3. Verify the Supabase dashboard state: tables, columns, RLS policies, Google provider, redirect allow-list and migration status.
4. Verify Vercel project/repository/production branch and obtain the current preview URL.
5. Run the pre-merge checklist above before implementing new features.
6. Report what is verified, what is missing and what you propose to change before making risky schema/auth changes.

---

## 15. Change log / decision history

- **Initial baseline:** a browser-based motorcycle mileage ledger using localStorage, a single HTML file, Chart.js, Tailwind CDN and Google Fonts.
- **Cloud direction:** selected Supabase for Google authentication and cloud persistence rather than adding a separate custom backend.
- **Source/deployment direction:** GitHub for source control and Vercel for preview/hosting.
- **Authentication implementation:** added Supabase browser client setup, Google OAuth sign-in/out, account identity UI, session handling and cloud data loading/saving.
- **Data migration decision:** migrate existing browser-local vehicle/log data only when the newly signed-in account has no remote records.
- **Design decision:** replace the dominant orange/generic look with a paper-inspired, editorial interface and four themes.
- **Feature scope decision:** keep Fuel Deals as Coming Soon; add Community and Gear as Coming Soon rather than shipping incomplete features.
- **Demo-data decision:** provide separate Load demo and Clear demo controls with stable sample IDs so demo records can be removed without wiping real data.
- **Catalogue decision:** support choosing a motorcycle from a catalogue while retaining a custom-bike path; start with Hunter 350 and expand later.
- **Image licensing decision:** use a Wikimedia Commons Hunter 350 image with CC BY-SA 4.0 attribution rather than treating it as public-domain.
- **Database migration decision:** add a public-read active vehicle catalogue and link vehicles to catalogue entries using `catalog_id` and `image_url`.
- **Release decision:** keep the PR in draft and test the Vercel preview before merging.

---

**End of current handoff record.** Update this document whenever a provider dashboard, database schema, deployment setting, product decision or major feature changes.


## 15. Production release and closed-beta status — 29 December 2026

### Release state

- The Google sign-in, Supabase cloud persistence, vehicle catalogue, demo-data isolation, and clear-all fixes were merged into `main` through PR #1.
- PR #1 is merged and closed. Merge commit: `d331d82324251c54275211d85b9ea424494602cd`.
- The merged production deployment passed its Vercel check.
- Production URL currently in use: [https://tankline-six.vercel.app](https://tankline-six.vercel.app).
- The owner manually tested the production build and confirmed that the core flows work.

### Verified user-facing behaviours

- Google sign-in and sign-out.
- Real vehicles and fuel logs save to Supabase and persist after signing out and back in with the same Google account.
- Demo ride loads and clears independently from real user records.
- Demo records are browser-only and intentionally excluded from Supabase sync. Their readable demo IDs are not UUIDs, so they must never be sent to UUID-backed database columns.
- Clear All uses the authenticated-user-scoped `clear_my_fuel_logs()` RPC, verifies deletion, and retains saved motorcycles.
- Overview and Ledger refresh after successful clearing.
- Multiple themes, including classic and current palettes.
- Quick Add Fuel Entry from Overview.

### Supabase database changes applied during release

- `vehicles` has `catalog_id` and `image_url` columns and the `vehicle_catalog` table is available.
- Authenticated users have owner-scoped SELECT, INSERT, UPDATE and DELETE policies on `vehicles` and `fuel_logs`.
- `public.clear_my_fuel_logs()` is a SECURITY DEFINER function that requires `auth.uid()` and deletes only rows whose `user_id` matches the caller. EXECUTE is granted to authenticated users.
- The SQL was applied in the project's Supabase SQL Editor during release testing. The matching migrations are retained under `supabase/migrations/`.

### Closed-beta recommendation

Start with a small group (approximately 5–10 riders) before spending on advertising or purchasing a custom domain. Ask testers to use their own bike and real refill workflow, and collect structured feedback after they have used it for a few days.

Suggested beta checks:
1. Open the production URL on Android Chrome and iPhone Safari where available.
2. Sign in with Google and add a motorcycle.
3. Add a refill, then sign out and back in; confirm the motorcycle and refill remain.
4. Load and clear demo data; verify real records remain unchanged.
5. Test Clear All only with disposable/test data; confirm the Ledger and Overview reset while motorcycles remain.
6. Test CSV export, print/PDF, theme selection and mobile layout.
7. Record bugs with device/browser, steps to reproduce and screenshots (avoid sharing personal account details).

### Outstanding / intentionally deferred

- A custom `.com` domain has not yet been purchased or connected. Continue using the production Vercel URL until a domain is selected and configured.
- Community, Gear and Fuel Deals remain Coming Soon.
- Native Android/iOS apps are out of scope; continue with the web/PWA approach.
- Paid infrastructure and advertising are deferred until beta feedback demonstrates demand.
- Do not describe the beta as a native app-store app. It is a web app/PWA that users open in their browser and may add to their home screen.



## 16. Expanded searchable motorcycle catalogue — 30 December 2026

A new catalogue expansion is prepared on branch `feature/expanded-bike-catalog`.

- Adds a Supabase seed migration at `supabase/migrations/20261230_expand_vehicle_catalog.sql` with 96 additional commonly selected India-market motorcycles across Hero, Honda, TVS, Bajaj, Royal Enfield, Yamaha, Suzuki, KTM, Triumph, Aprilia, BMW Motorrad, Kawasaki, Jawa, Yezdi, BSA, Benelli and Keeway.
- Keeps the existing Hunter 350 record and its Wikimedia Commons image attribution intact.
- The Add Bike form now includes a search field that filters the catalogue by manufacturer or model before the user selects an entry.
- Selecting a catalogue model fills the bike name and the catalogue tank-capacity value; users can still edit the capacity or choose “My bike is not listed” and enter a custom model.
- Most new catalogue entries intentionally have no image; the preview is hidden when no licensed image and attribution are available. Do not scrape or hotlink manufacturer images without checking their reuse rights.
- The app reads active catalogue rows from `public.vehicle_catalog` in Supabase. The migration must be run manually in Supabase SQL Editor; deploying the frontend alone does not seed the database.

The change is intended for India-market beta users and is a starter catalogue, not an exhaustive global model/variant database. Specifications such as engine displacement and tank capacity should be treated as reference values and can be refined as the catalogue is maintained.
