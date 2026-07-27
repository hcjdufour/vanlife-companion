-- ============================================================
-- Schema Supabase pour l'app compagnon de route en van
-- ============================================================

create table public.preferences (
    user_id uuid references auth.users(id) on delete cascade primary key,
    max_drive_time_minutes integer default 60,
    allow_highway boolean default true,
    max_speed_highway_kmh integer default 110,
    updated_at timestamptz default now()
  );

create table public.spots (
    id uuid primary key default gen_random_uuid(),
    user_id uuid references auth.users(id) on delete cascade not null,
    name text not null,
    type text not null check (type in ('resto', 'viewpoint', 'night_spot', 'other')),
    latitude double precision not null,
    longitude double precision not null,
    notes text,
    rating smallint check (rating between 1 and 5),
    created_at timestamptz default now()
  );

create index spots_user_id_idx on public.spots(user_id);

-- ============================================================
-- Securite : Row Level Security (RLS)
-- ============================================================

alter table public.preferences enable row level security;
alter table public.spots enable row level security;

create policy "Users can view own preferences"
  on public.preferences for select
  using (auth.uid() = user_id);

create policy "Users can update own preferences"
  on public.preferences for update
  using (auth.uid() = user_id);

create policy "Users can insert own preferences"
  on public.preferences for insert
  with check (auth.uid() = user_id);

create policy "Users can view own spots"
  on public.spots for select
  using (auth.uid() = user_id);

create policy "Users can insert own spots"
  on public.spots for insert
  with check (auth.uid() = user_id);

create policy "Users can update own spots"
  on public.spots for update
  using (auth.uid() = user_id);

create policy "Users can delete own spots"
  on public.spots for delete
  using (auth.uid() = user_id);
