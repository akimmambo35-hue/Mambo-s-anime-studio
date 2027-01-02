-- MAMBO ANIME STUDIO cloud workspace schema
-- Run in the Supabase SQL Editor after creating a project and enabling Auth.
create extension if not exists pgcrypto;

create table if not exists public.studio_projects (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  title text not null,
  genre text not null default '',
  status text not null default 'Concept',
  logline text not null default '',
  progress integer not null default 0 check (progress between 0 and 100),
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.studio_characters (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  project_id uuid not null references public.studio_projects(id) on delete cascade,
  name text not null,
  role text not null default '',
  traits text not null default '',
  biography text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.studio_episodes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  project_id uuid not null references public.studio_projects(id) on delete cascade,
  title text not null,
  stage text not null default 'Outline',
  summary text not null default '',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.studio_storyboard_shots (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  project_id uuid not null references public.studio_projects(id) on delete cascade,
  scene text not null,
  camera_direction text not null default '',
  action_description text not null default '',
  status text not null default 'Planned',
  sort_order integer not null default 0,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.studio_continuity_notes (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  project_id uuid not null references public.studio_projects(id) on delete cascade,
  topic text not null,
  category text not null default 'Canon fact',
  detail text not null,
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

create table if not exists public.studio_assets (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null references auth.users(id) on delete cascade,
  project_id uuid not null references public.studio_projects(id) on delete cascade,
  name text not null,
  asset_type text not null default 'Other',
  file_url text not null default '',
  status text not null default 'Needed',
  created_at timestamptz not null default now(),
  updated_at timestamptz not null default now()
);

-- Every table is private to its signed-in owner. Never expose the service-role key in the browser.
do $$
declare t text;
begin
  foreach t in array array[
    'studio_projects','studio_characters','studio_episodes',
    'studio_storyboard_shots','studio_continuity_notes','studio_assets'
  ] loop
    execute format('alter table public.%I enable row level security', t);
    execute format('drop policy if exists "owner can manage own rows" on public.%I', t);
    execute format('create policy "owner can manage own rows" on public.%I for all using (auth.uid() = user_id) with check (auth.uid() = user_id)', t);
  end loop;
end $$;

create index if not exists studio_projects_owner_idx on public.studio_projects(user_id);
create index if not exists studio_characters_project_idx on public.studio_characters(user_id, project_id);
create index if not exists studio_episodes_project_idx on public.studio_episodes(user_id, project_id);
create index if not exists studio_shots_project_idx on public.studio_storyboard_shots(user_id, project_id);
create index if not exists studio_notes_project_idx on public.studio_continuity_notes(user_id, project_id);
create index if not exists studio_assets_project_idx on public.studio_assets(user_id, project_id);
