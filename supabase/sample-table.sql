-- Sample table to verify Supabase is connected and working.
-- Run this once in Supabase: SQL Editor → New query → paste → Run

create table if not exists public.health_check (
  id bigint generated always as identity primary key,
  message text not null default 'Supabase is working!',
  created_at timestamptz not null default now()
);

insert into public.health_check (message)
select 'Supabase is working!'
where not exists (select 1 from public.health_check);

alter table public.health_check enable row level security;

create policy "Allow public read"
  on public.health_check
  for select
  to anon, authenticated
  using (true);
