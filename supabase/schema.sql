-- Alpona Spam: event log for shared rooms.
-- Run this once in the Supabase SQL editor.
-- Realtime broadcast + presence use public channels and need no table.

create table if not exists public.events (
  id         bigint generated always as identity primary key,
  room       text        not null check (char_length(room) between 3 and 8),
  player     text        not null check (char_length(player) <= 16),
  ev         jsonb       not null,
  created_at timestamptz not null default now()
);

create index if not exists events_room_id_idx on public.events (room, id);

alter table public.events enable row level security;

-- Anyone with a room code can read and append. No updates or deletes.
drop policy if exists "read events" on public.events;
create policy "read events" on public.events
  for select to anon, authenticated using (true);

drop policy if exists "append events" on public.events;
create policy "append events" on public.events
  for insert to anon, authenticated
  with check (
    ev ? 't'
    and ev->>'t' in ('op', 'undo')
    and pg_column_size(ev) < 32768
  );
