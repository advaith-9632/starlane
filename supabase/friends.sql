-- Starlane: usernames, friends, presence and best times.
-- Run once in the Supabase SQL Editor after schema.sql. Safe to run again.

-- usernames: public to signed-in players so friends can find each other
create table if not exists public.players (
  id         uuid primary key default auth.uid() references auth.users(id) on delete cascade,
  username   text not null check (username ~ '^[A-Za-z0-9_]{3,16}$'),
  created_at timestamptz not null default now()
);
create unique index if not exists players_username_ci on public.players (lower(username));
alter table public.players enable row level security;
drop policy if exists "players readable" on public.players;
drop policy if exists "add own player"   on public.players;
drop policy if exists "rename own player" on public.players;
create policy "players readable"  on public.players for select to authenticated using (true);
create policy "add own player"    on public.players for insert to authenticated with check ((select auth.uid()) = id);
create policy "rename own player" on public.players for update to authenticated using ((select auth.uid()) = id) with check ((select auth.uid()) = id);
revoke all on public.players from anon;
grant select, insert, update on public.players to authenticated;

-- friendships: one row per pair, made through request_friend()
create table if not exists public.friendships (
  requester  uuid not null references public.players(id) on delete cascade,
  addressee  uuid not null references public.players(id) on delete cascade,
  status     text not null default 'pending' check (status in ('pending', 'accepted')),
  created_at timestamptz not null default now(),
  primary key (requester, addressee),
  check (requester <> addressee)
);
alter table public.friendships enable row level security;
drop policy if exists "see own friendships"    on public.friendships;
drop policy if exists "accept a request"       on public.friendships;
drop policy if exists "remove own friendships" on public.friendships;
create policy "see own friendships"    on public.friendships for select to authenticated using ((select auth.uid()) in (requester, addressee));
create policy "accept a request"       on public.friendships for update to authenticated using ((select auth.uid()) = addressee) with check (status = 'accepted');
create policy "remove own friendships" on public.friendships for delete to authenticated using ((select auth.uid()) in (requester, addressee));
revoke all on public.friendships from anon;
grant select, delete on public.friendships to authenticated;
grant update (status) on public.friendships to authenticated;   -- only the status can change, so nobody can rewrite who a request is between

create or replace function public.is_friend(a uuid, b uuid) returns boolean language sql stable security definer set search_path = '' as $$
  select exists (select 1 from public.friendships f where f.status = 'accepted'
    and ((f.requester = a and f.addressee = b) or (f.requester = b and f.addressee = a)));
$$;
revoke execute on function public.is_friend(uuid, uuid) from public, anon;
grant execute on function public.is_friend(uuid, uuid) to authenticated;

-- send a request by username; if they already asked you, it becomes a friendship
create or replace function public.request_friend(p_username text) returns text language plpgsql security definer set search_path = '' as $$
declare me uuid := auth.uid(); them uuid;
begin
  if me is null then return 'signed_out'; end if;
  if not exists (select 1 from public.players where id = me) then return 'no_username'; end if;
  select id into them from public.players where lower(username) = lower(trim(p_username));
  if them is null then return 'not_found'; end if;
  if them = me then return 'self'; end if;
  if exists (select 1 from public.friendships where requester = me and addressee = them) then return 'already'; end if;
  if exists (select 1 from public.friendships where requester = them and addressee = me) then
    update public.friendships set status = 'accepted' where requester = them and addressee = me;
    return 'accepted';
  end if;
  if (select count(*) from public.friendships where requester = me and status = 'pending') >= 50 then return 'too_many'; end if;
  insert into public.friendships (requester, addressee) values (me, them);
  return 'sent';
end; $$;
revoke execute on function public.request_friend(text) from public, anon;
grant execute on function public.request_friend(text) to authenticated;

-- presence: what you're doing, visible to you and your friends only
create table if not exists public.presence (
  user_id   uuid primary key default auth.uid() references public.players(id) on delete cascade,
  last_seen timestamptz not null default now(),
  activity  text check (char_length(activity) <= 20),
  room      text check (room ~ '^[A-Z]{4}$'),
  course    text check (course ~ '^[A-Z0-9]{3,6}$')
);
alter table public.presence enable row level security;
drop policy if exists "friends see presence" on public.presence;
drop policy if exists "add own presence"     on public.presence;
drop policy if exists "update own presence"  on public.presence;
create policy "friends see presence" on public.presence for select to authenticated using ((select auth.uid()) = user_id or public.is_friend((select auth.uid()), user_id));
create policy "add own presence"     on public.presence for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "update own presence"  on public.presence for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
revoke all on public.presence from anon;
grant select, insert, update on public.presence to authenticated;
create or replace function public.presence_touch() returns trigger language plpgsql set search_path = '' as $$
begin new.last_seen := now(); return new; end; $$;
drop trigger if exists presence_touch on public.presence;
create trigger presence_touch before insert or update on public.presence for each row execute function public.presence_touch();

-- best Time Trial times per course, visible to you and your friends
create table if not exists public.best_times (
  user_id    uuid not null default auth.uid() references public.players(id) on delete cascade,
  course     text not null check (course ~ '^[A-Z0-9]{3,6}$'),
  time_ms    integer not null check (time_ms between 15000 and 3600000),
  updated_at timestamptz not null default now(),
  primary key (user_id, course)
);
alter table public.best_times enable row level security;
drop policy if exists "friends see times" on public.best_times;
drop policy if exists "add own time"      on public.best_times;
drop policy if exists "update own time"   on public.best_times;
create policy "friends see times" on public.best_times for select to authenticated using ((select auth.uid()) = user_id or public.is_friend((select auth.uid()), user_id));
create policy "add own time"      on public.best_times for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "update own time"   on public.best_times for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
revoke all on public.best_times from anon;
grant select, insert, update on public.best_times to authenticated;

-- keeps whichever time is faster
create or replace function public.submit_time(p_course text, p_ms integer) returns integer language sql security invoker set search_path = '' as $$
  insert into public.best_times (user_id, course, time_ms) values (auth.uid(), upper(p_course), p_ms)
  on conflict (user_id, course) do update set time_ms = least(public.best_times.time_ms, excluded.time_ms), updated_at = now()
  returning time_ms;
$$;
revoke execute on function public.submit_time(text, integer) from public, anon;
grant execute on function public.submit_time(text, integer) to authenticated;
