-- Выполнить один раз в Supabase: SQL Editor -> New query -> Run
create table if not exists public.wishlist (
  id text primary key,
  data jsonb not null,
  updated_at timestamptz not null default now()
);
alter table public.wishlist enable row level security;
create policy "read" on public.wishlist for select to anon using (id = 'main');
create policy "insert" on public.wishlist for insert to anon with check (id = 'main');
create policy "update" on public.wishlist for update to anon using (id = 'main') with check (id = 'main');
grant select, insert, update on public.wishlist to anon;
