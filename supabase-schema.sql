-- KITCHEN QR ORDERING: run this entire file in Supabase SQL Editor.
-- In Supabase Auth settings, turn OFF public sign-ups. Create staff/admin users manually.
create extension if not exists pgcrypto;

create table if not exists public.menu_items (
  id uuid primary key default gen_random_uuid(),
  name text not null,
  category text not null,
  description text default '',
  price numeric(10,0) not null check (price >= 0),
  image_url text,
  available boolean not null default true,
  created_at timestamptz not null default now()
);

create table if not exists public.orders (
  id uuid primary key default gen_random_uuid(),
  table_number text not null,
  items jsonb not null,
  total numeric(10,0) not null check (total >= 0),
  note text default '',
  status text not null default 'new' check (status in ('new','preparing','ready','completed')),
  created_at timestamptz not null default now()
);

create table if not exists public.staff_calls (
  id uuid primary key default gen_random_uuid(),
  table_number text not null,
  status text not null default 'open' check (status in ('open','done')),
  created_at timestamptz not null default now()
);

alter table public.menu_items enable row level security;
alter table public.orders enable row level security;
alter table public.staff_calls enable row level security;

-- Guests can see available menu items and submit orders / staff requests.
create policy "Anyone can view available menu" on public.menu_items
for select to anon, authenticated using (available = true);
create policy "Staff can manage menu" on public.menu_items
for all to authenticated using (true) with check (true);

create policy "Guests can create orders" on public.orders
for insert to anon, authenticated with check (true);
create policy "Staff can view orders" on public.orders
for select to authenticated using (true);
create policy "Staff can update orders" on public.orders
for update to authenticated using (true) with check (true);

create policy "Guests can call staff" on public.staff_calls
for insert to anon, authenticated with check (true);
create policy "Staff can view staff calls" on public.staff_calls
for select to authenticated using (true);
create policy "Staff can update staff calls" on public.staff_calls
for update to authenticated using (true) with check (true);

-- Enable Realtime events for the staff dashboard.
do $$ begin
  alter publication supabase_realtime add table public.orders;
exception when duplicate_object then null; when others then null; end $$;
do $$ begin
  alter publication supabase_realtime add table public.staff_calls;
exception when duplicate_object then null; when others then null; end $$;
do $$ begin
  alter publication supabase_realtime add table public.menu_items;
exception when duplicate_object then null; when others then null; end $$;

-- IMPORTANT SECURITY NOTE:
-- This starter allows anonymous customers to submit order JSON and staff calls.
-- It does not expose order reads to guests. Staff/admin pages require a Supabase Auth account.
-- For production, add server-side validation/rate limiting and review policies before public launch.
