-- Ledger League shared live dashboard setup
-- Run this entire script once in Supabase Dashboard > SQL Editor.

create table if not exists public.ledger_league_state (
  id text primary key,
  payload jsonb not null default '{}'::jsonb,
  updated_at timestamptz not null default now()
);

alter table public.ledger_league_state enable row level security;

grant select, insert, update on public.ledger_league_state to anon;

drop policy if exists "Ledger League public read" on public.ledger_league_state;
drop policy if exists "Ledger League public insert" on public.ledger_league_state;
drop policy if exists "Ledger League public update" on public.ledger_league_state;

-- These policies allow the browser-only competition app to sync without user accounts.
-- Do not store sensitive personal information in this table.
create policy "Ledger League public read"
  on public.ledger_league_state for select to anon using (true);

create policy "Ledger League public insert"
  on public.ledger_league_state for insert to anon with check (true);

create policy "Ledger League public update"
  on public.ledger_league_state for update to anon using (true) with check (true);

-- Enable live database change notifications for this table.
alter publication supabase_realtime add table public.ledger_league_state;
