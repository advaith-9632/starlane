-- Starlane: keep each player's best run on a preset track (sector times + a compact ghost recording), and hand out the
-- record holder's run so others can race its ghost. Run once in the Supabase SQL Editor after tracks.sql. Safe to run again.
alter table public.track_records add column if not exists splits integer[];
alter table public.track_records add column if not exists ghost text;
alter table public.track_records drop constraint if exists track_records_ghost_size;
alter table public.track_records add constraint track_records_ghost_size check (ghost is null or length(ghost) < 400000);
alter table public.track_records drop constraint if exists track_records_splits_len;
alter table public.track_records add constraint track_records_splits_len check (splits is null or array_length(splits, 1) <= 8);

-- like submit_track_time, but a faster run also replaces the stored sector times and ghost
create or replace function public.submit_track_run(p_track text, p_ms integer, p_splits integer[], p_ghost text) returns integer
language plpgsql security invoker set search_path = '' as $$
declare t text := upper(p_track); best integer;
begin
  if t <> all (array['SL01','SL02','SL03','SL04','SL05','SL06','SL07','SL08','SL09','SL10','SL11','SL12']) then raise exception 'not a preset track'; end if;
  insert into public.track_records as r (user_id, track, time_ms, splits, ghost) values (auth.uid(), t, p_ms, p_splits, p_ghost)
  on conflict (user_id, track) do update set
    splits = case when excluded.time_ms < r.time_ms or (r.ghost is null and excluded.time_ms <= r.time_ms) then excluded.splits else r.splits end,
    ghost  = case when excluded.time_ms < r.time_ms or (r.ghost is null and excluded.time_ms <= r.time_ms) then excluded.ghost else r.ghost end,
    updated_at = case when excluded.time_ms < r.time_ms then now() else r.updated_at end,
    time_ms = least(r.time_ms, excluded.time_ms)
  returning time_ms into best;
  return best;
end; $$;
revoke execute on function public.submit_track_run(text, integer, integer[], text) from public, anon;
grant execute on function public.submit_track_run(text, integer, integer[], text) to authenticated;

-- the fastest run on a track that has a ghost, with the holder's username
create or replace function public.track_record_run(p_track text) returns table(username text, time_ms integer, splits integer[], ghost text, is_me boolean)
language sql stable security definer set search_path = '' as $$
  select p.username, r.time_ms, r.splits, r.ghost, r.user_id = auth.uid()
  from public.track_records r join public.players p on p.id = r.user_id
  where r.track = upper(p_track) and r.ghost is not null order by r.time_ms, r.updated_at limit 1;
$$;
revoke execute on function public.track_record_run(text) from public;
grant execute on function public.track_record_run(text) to anon, authenticated;
