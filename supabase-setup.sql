-- AA Movers LTD bookings database. Run once in a new Supabase project (SQL Editor → New query → Run).
create table public.owners (email text primary key);
alter table public.owners enable row level security;
create policy "no direct access" on public.owners for select to authenticated using (false);
insert into public.owners(email) values ('info@aamoversltd.co.uk');

create table public.bookings (
  id uuid primary key default gen_random_uuid(),
  created_at timestamptz not null default now(),
  status text not null default 'New' check (status in ('New','Quoted','Confirmed','Completed','Cancelled')),
  source text not null default 'Website' check (char_length(source) <= 40),
  service text not null check (service in ('House removal','Flat move','Office move','Man and van','Single item')),
  property_size text check (char_length(property_size) <= 40),
  move_date date,
  time_slot text check (char_length(time_slot) <= 20),
  from_postcode text not null check (char_length(from_postcode) between 2 and 12),
  from_access text check (char_length(from_access) <= 40),
  to_postcode text check (char_length(to_postcode) <= 12),
  to_access text check (char_length(to_access) <= 40),
  extras text check (char_length(extras) <= 300),
  name text not null check (char_length(name) between 1 and 100),
  phone text not null check (char_length(phone) between 5 and 30),
  email text check (char_length(email) <= 200),
  notes text check (char_length(notes) <= 2000),
  quote text check (char_length(quote) <= 60),
  owner_notes text check (char_length(owner_notes) <= 4000)
);
create index bookings_date_idx on public.bookings(move_date);
alter table public.bookings enable row level security;

create schema if not exists private;
create or replace function private.is_owner() returns boolean
language sql stable security definer set search_path = public as $$
  select exists (select 1 from public.owners o where o.email = lower(coalesce(auth.jwt()->>'email','')));
$$;
revoke all on function private.is_owner() from public, anon;
grant usage on schema private to authenticated;
grant execute on function private.is_owner() to authenticated;

-- Customers can only send a new website request.
create policy "public can submit website bookings" on public.bookings for insert to anon, authenticated
  with check (status = 'New' and source = 'Website' and quote is null and owner_notes is null and move_date >= current_date - 1);
-- The owner can do everything.
create policy "owner reads" on public.bookings for select to authenticated using (private.is_owner());
create policy "owner adds" on public.bookings for insert to authenticated with check (private.is_owner());
create policy "owner updates" on public.bookings for update to authenticated using (private.is_owner()) with check (private.is_owner());
create policy "owner deletes" on public.bookings for delete to authenticated using (private.is_owner());
grant insert on public.bookings to anon;
grant select, insert, update, delete on public.bookings to authenticated;
