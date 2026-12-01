-- Starlane: admin and developer accounts, by Google email.
-- Admin (only advaithkatreya@gmail.com): everything, and can add or remove developers.
-- Developers: every ship, upgrade and cosmetic, plus the staff-only cosmetics. They can't add anyone.
-- Run once in the Supabase SQL Editor. Safe to run again.

create table if not exists public.staff (
  email    text primary key check (email = lower(email) and email like '%@%'),
  role     text not null check (role in ('admin', 'developer')),
  added_at timestamptz not null default now()
);
alter table public.staff enable row level security;

-- the signed-in player's role, from the email Google verified (null for everyone else)
create or replace function public.my_role() returns text language sql stable security definer set search_path = '' as $$
  select role from public.staff where email = lower(coalesce(auth.jwt() ->> 'email', ''));
$$;
revoke execute on function public.my_role() from public, anon;
grant execute on function public.my_role() to authenticated;

drop policy if exists "staff visible to admin" on public.staff;
drop policy if exists "admin adds developers"  on public.staff;
drop policy if exists "admin removes developers" on public.staff;
create policy "staff visible to admin"   on public.staff for select to authenticated using (public.my_role() = 'admin' or email = lower(auth.jwt() ->> 'email'));
create policy "admin adds developers"    on public.staff for insert to authenticated with check (public.my_role() = 'admin' and role = 'developer');
create policy "admin removes developers" on public.staff for delete to authenticated using (public.my_role() = 'admin' and role = 'developer');
revoke all on public.staff from anon;
grant select, insert, delete on public.staff to authenticated;

insert into public.staff (email, role) values ('advaithkatreya@gmail.com', 'admin')
on conflict (email) do update set role = 'admin';
