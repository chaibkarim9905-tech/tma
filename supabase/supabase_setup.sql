-- TMA live inbox. Paste in Supabase > SQL Editor > New query > Run.
create table if not exists public.inbox (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  doc jsonb not null
);
alter table public.inbox enable row level security;
-- The TMA page (publishable key) may only read. Make writes with the secret key.
drop policy if exists "TMA can read the inbox" on public.inbox;
create policy "TMA can read the inbox" on public.inbox for select to anon using (true);
-- Make the table reachable through the Data API (needed if "Grant API access" was off).
grant usage on schema public to anon, service_role;
grant select on public.inbox to anon;
grant select, insert, update, delete on public.inbox to service_role;
grant usage, select on all sequences in schema public to service_role;
