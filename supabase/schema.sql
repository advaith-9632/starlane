-- Starlane: cloud saves for signed-in players.
-- Run this once in the Supabase SQL Editor. Safe to run again.

create table if not exists public.saves (
  user_id    uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  data       jsonb not null,
  updated_at timestamptz not null default now(),
  constraint saves_small check (pg_column_size(data) < 32000)
);

alter table public.saves enable row level security;

drop policy if exists "read own save"   on public.saves;
drop policy if exists "add own save"    on public.saves;
drop policy if exists "change own save" on public.saves;
create policy "read own save"   on public.saves for select to authenticated using ((select auth.uid()) = user_id);
create policy "add own save"    on public.saves for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "change own save" on public.saves for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);

revoke all on public.saves from anon;
grant select, insert, update on public.saves to authenticated;

-- the server's clock decides when a save was last changed (used to sync between devices)
create or replace function public.saves_touch() returns trigger language plpgsql set search_path = '' as $$
begin new.updated_at := now(); return new; end; $$;
drop trigger if exists saves_touch on public.saves;
create trigger saves_touch before insert or update on public.saves for each row execute function public.saves_touch();

-- "Delete account" in the game: removes the player's login and (through the cascade) their save
create or replace function public.delete_my_account() returns void language plpgsql security definer set search_path = '' as $$
begin
  if auth.uid() is null then raise exception 'not signed in'; end if;
  delete from auth.users where id = auth.uid();
end; $$;
revoke execute on function public.delete_my_account() from public, anon;
grant execute on function public.delete_my_account() to authenticated;
