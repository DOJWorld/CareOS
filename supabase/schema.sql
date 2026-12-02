-- Run once in Supabase > SQL Editor.
-- SYNTHETIC DEMO DATA ONLY: the anon role can read/write the single 'demo' row.
create table if not exists public.careos_state (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.careos_state enable row level security;
create policy "demo read" on public.careos_state for select to anon using (id = 'demo');
create policy "demo insert" on public.careos_state for insert to anon with check (id = 'demo');
create policy "demo update" on public.careos_state for update to anon using (id = 'demo') with check (id = 'demo');
create policy "demo delete" on public.careos_state for delete to anon using (id = 'demo');
