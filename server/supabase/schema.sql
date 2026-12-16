-- Pirate Sea 0.36.0 — Supabase PostgreSQL Schema & Row-Level Security

create table if not exists public."Players" (
    id uuid primary key default auth.uid(),
    nickname text not null check (char_length(nickname) between 1 and 24),
    registered_at timestamptz not null default now(),
    stats jsonb not null default '{}'::jsonb,
    achievements jsonb not null default '{}'::jsonb
);

create table if not exists public."CommunityEvents" (
    id text primary key,
    title text not null,
    description text not null,
    starts_at timestamptz not null,
    ends_at timestamptz not null,
    status text not null check (status in ('scheduled', 'active', 'ended')),
    total_progress bigint not null default 0,
    target_progress bigint not null check (target_progress > 0)
);

create table if not exists public."EventParticipants" (
    event_id text not null references public."CommunityEvents"(id) on delete cascade,
    player_id uuid not null references public."Players"(id) on delete cascade,
    personal_contribution bigint not null default 0,
    claimed_rewards jsonb not null default '[]'::jsonb,
    primary key (event_id, player_id)
);

create table if not exists public."EventArchive" (
    event_id text primary key,
    title text not null,
    final_progress bigint not null,
    winners jsonb not null default '[]'::jsonb,
    summary_stats jsonb not null default '{}'::jsonb,
    reward_history jsonb not null default '[]'::jsonb,
    ended_at timestamptz not null default now()
);

create table if not exists public."Leaderboards" (
    player_id uuid not null references public."Players"(id) on delete cascade,
    nickname text not null,
    score bigint not null default 0,
    rank int,
    period text not null default 'weekly',
    primary key (player_id, period)
);

create table if not exists public."WorldState" (
    key text primary key,
    liberated_islands jsonb not null default '[]'::jsonb,
    open_trade_routes jsonb not null default '[]'::jsonb,
    permanent_changes jsonb not null default '{}'::jsonb,
    updated_at timestamptz not null default now()
);

-- Enable Row-Level Security on every table
alter table public."Players" enable row level security;
alter table public."CommunityEvents" enable row level security;
alter table public."EventParticipants" enable row level security;
alter table public."EventArchive" enable row level security;
alter table public."Leaderboards" enable row level security;
alter table public."WorldState" enable row level security;

-- Players: public read, owner-only profile update (stats/achievements modified via Edge Functions / service role only)
create policy "Players readable by all" on public."Players" for select using (true);
create policy "Players insert own row" on public."Players" for insert with check (auth.uid() = id);
create policy "Players update own nickname" on public."Players" for update using (auth.uid() = id) with check (auth.uid() = id);

-- CommunityEvents, EventArchive, Leaderboards, WorldState: read-only from client (writes via Edge Functions only)
create policy "Events readable by all" on public."CommunityEvents" for select using (true);
create policy "Participants read own" on public."EventParticipants" for select using (auth.uid() = player_id);
create policy "Archive readable by all" on public."EventArchive" for select using (true);
create policy "Leaderboards readable by all" on public."Leaderboards" for select using (true);
create policy "WorldState readable by all" on public."WorldState" for select using (true);
