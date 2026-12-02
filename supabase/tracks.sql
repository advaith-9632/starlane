-- Starlane: preset-track leaderboards and friend invites. Run once in the Supabase SQL Editor after friends.sql. Safe to run again.

-- each signed-in player's best time on each preset track; anyone (even signed out) can read the leaderboard
create table if not exists public.track_records (
  user_id    uuid not null default auth.uid() references public.players(id) on delete cascade,
  track      text not null,
  time_ms    integer not null check (time_ms between 20000 and 3600000),
  updated_at timestamptz not null default now(),
  primary key (user_id, track)
);
create index if not exists track_records_rank on public.track_records (track, time_ms);
alter table public.track_records enable row level security;
drop policy if exists "records readable" on public.track_records;
drop policy if exists "add own record"   on public.track_records;
drop policy if exists "improve own record" on public.track_records;
create policy "records readable"   on public.track_records for select to anon, authenticated using (true);
create policy "add own record"     on public.track_records for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "improve own record" on public.track_records for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
grant select on public.track_records to anon, authenticated;
grant insert, update on public.track_records to authenticated;

-- only the preset tracks have leaderboards; keeps the faster time
create or replace function public.submit_track_time(p_track text, p_ms integer) returns integer language plpgsql security invoker set search_path = '' as $$
declare t text := upper(p_track); best integer;
begin
  if t <> all (array['SL01','SL02','SL03','SL04','SL05','SL06','SL07','SL08','SL09','SL10','SL11','SL12']) then raise exception 'not a preset track'; end if;
  insert into public.track_records (user_id, track, time_ms) values (auth.uid(), t, p_ms)
  on conflict (user_id, track) do update set time_ms = least(public.track_records.time_ms, excluded.time_ms),
    updated_at = case when excluded.time_ms < public.track_records.time_ms then now() else public.track_records.updated_at end
  returning time_ms into best;
  return best;
end; $$;
revoke execute on function public.submit_track_time(text, integer) from public, anon;
grant execute on function public.submit_track_time(text, integer) to authenticated;

-- top 10 for one track, with usernames (players aren't readable when signed out, so this runs as the owner)
create or replace function public.track_top(p_track text) returns table(rank integer, username text, time_ms integer, is_me boolean)
language sql stable security definer set search_path = '' as $$
  select (row_number() over (order by r.time_ms, r.updated_at))::integer, p.username, r.time_ms, r.user_id = auth.uid()
  from public.track_records r join public.players p on p.id = r.user_id
  where r.track = upper(p_track) order by r.time_ms, r.updated_at limit 10;
$$;
-- your own place on a track, even outside the top 10
create or replace function public.track_rank(p_track text) returns table(rank integer, time_ms integer)
language sql stable security definer set search_path = '' as $$
  select (select count(*) from public.track_records o where o.track = upper(p_track) and (o.time_ms < m.time_ms or (o.time_ms = m.time_ms and o.updated_at < m.updated_at)))::integer + 1, m.time_ms
  from public.track_records m where m.track = upper(p_track) and m.user_id = auth.uid();
$$;
-- the record holder on every track, for the track list
create or replace function public.track_leaders() returns table(track text, username text, time_ms integer)
language sql stable security definer set search_path = '' as $$
  select distinct on (r.track) r.track, p.username, r.time_ms
  from public.track_records r join public.players p on p.id = r.user_id order by r.track, r.time_ms, r.updated_at;
$$;
revoke execute on function public.track_top(text), public.track_rank(text), public.track_leaders() from public;
grant execute on function public.track_top(text), public.track_leaders() to anon, authenticated;
grant execute on function public.track_rank(text) to authenticated;

-- race invites between friends
create table if not exists public.invites (
  id         bigint generated always as identity primary key,
  from_user  uuid not null default auth.uid() references public.players(id) on delete cascade,
  to_user    uuid not null references public.players(id) on delete cascade,
  room       text not null check (room ~ '^[A-Z]{4}$'),
  created_at timestamptz not null default now()
);
create unique index if not exists invites_once on public.invites (from_user, to_user, room);
alter table public.invites enable row level security;
drop policy if exists "invite a friend"   on public.invites;
drop policy if exists "see own invites"   on public.invites;
drop policy if exists "clear own invites" on public.invites;
create policy "invite a friend"   on public.invites for insert to authenticated with check ((select auth.uid()) = from_user and public.is_friend((select auth.uid()), to_user));
create policy "see own invites"   on public.invites for select to authenticated using ((select auth.uid()) in (from_user, to_user));
create policy "clear own invites" on public.invites for delete to authenticated using ((select auth.uid()) in (from_user, to_user));
revoke all on public.invites from anon;
grant select, insert, delete on public.invites to authenticated;
