-- Run this in your Supabase project SQL Editor.
-- IMPORTANT: Replace 'yourname@gmail.com' with your own real Gmail ID before clicking Run!

create table if not exists public.musafirs_kahani_memories (
  id text primary key,
  room text not null default 'mountains-2026',
  title text not null,
  trip text not null,
  location text default '',
  date text default '',
  author text default '',
  type text not null default 'photo',
  mood text default 'Awestruck',
  favorite boolean default false,
  media_data text not null,
  audio_data text,
  audio_duration integer default 0,
  note text default '',
  updated_at timestamptz default now()
);

alter table public.musafirs_kahani_memories enable row level security;

-- Only users signed in with Google can view & listen
create policy "Google signed-in users can listen" on public.musafirs_kahani_memories
  for select using (auth.role() = 'authenticated');

-- Only the Owner Google account can add/edit/delete
create policy "Creator can add memories" on public.musafirs_kahani_memories
  for insert with check (auth.jwt() ->> 'email' = 'yourname@gmail.com');

create policy "Creator can edit memories" on public.musafirs_kahani_memories
  for update using (auth.jwt() ->> 'email' = 'yourname@gmail.com');

create policy "Creator can delete memories" on public.musafirs_kahani_memories
  for delete using (auth.jwt() ->> 'email' = 'yourname@gmail.com');

-- Optional table to sync owner-managed email invites online
create table if not exists public.musafirs_kahani_invites (
  token text primary key,
  email text not null,
  name text default '',
  scope text not null default 'all',
  allowed_trips jsonb default '[]'::jsonb,
  allowed_ids jsonb default '[]'::jsonb,
  message text default '',
  created_at timestamptz default now()
);
