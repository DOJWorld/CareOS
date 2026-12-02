# CAREOS free showcase deployment (Built by The Forge)

Stack: GitHub (code) -> Netlify (hosting) -> Supabase (database). Render is NOT needed yet.

## Why not Render?
Free Render web services sleep after 15 minutes (about 1 minute cold start) and free Render Postgres expires after 30 days. Use Render only once a real FastAPI backend exists, and keep the database on Supabase.

## Steps
1. GitHub: create a PRIVATE repo, upload every file in this zip (keep folders). 
2. Supabase: New project (free). SQL Editor > paste supabase/schema.sql > Run. Project Settings > API: copy Project URL and the anon public key.
3. Netlify: Add new site > Import from GitHub > pick the repo. Build settings come from netlify.toml. Site configuration > Environment variables: add SUPABASE_URL and SUPABASE_ANON_KEY. Deploy.
4. GitHub keep-alive: repo Settings > Secrets and variables > Actions > add SUPABASE_URL and SUPABASE_ANON_KEY. The workflow pings Supabase every 3 days so the free project is not paused after a week idle.
5. Open the Netlify URL. Administration (System administrator sign-in) shows the storage status.

## Limits to know
- Supabase free: 500 MB, project pauses after about a week of low activity, no automatic backups.
- This demo stores one JSON row; anyone with the site can change the demo data. Synthetic data only; do not enter real residents.
- Real authentication, row-level permissions per user and UK data residency need the production backend and are not part of this showcase.
