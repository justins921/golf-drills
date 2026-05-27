-- Golf practice & performance tracking schema (PostgreSQL)

create extension if not exists pgcrypto;

create table rounds (
  id uuid primary key default gen_random_uuid(),
  date date not null,
  course text,
  score int,
  putts int,
  gir int,
  fairways int,
  sg_putting numeric(5,2),
  sg_short numeric(5,2),
  sg_approach numeric(5,2),
  sg_driving numeric(5,2),
  notes text,
  three_putts int,
  missed_inside_10 int,
  created_at timestamptz not null default now()
);

create table sessions (
  id uuid primary key default gen_random_uuid(),
  date date not null,
  focus_type text,
  duration_min int,
  drills_completed jsonb not null default '[]'::jsonb,
  notes text,
  learnings text,
  created_at timestamptz not null default now()
);

create table assessments (
  id uuid primary key default gen_random_uuid(),
  date date not null,
  short_3ft int check (short_3ft between 0 and 20),
  short_6ft int check (short_6ft between 0 and 20),
  short_9ft int check (short_9ft between 0 and 20),
  long_20  int check (long_20  between 0 and 10),
  long_30  int check (long_30  between 0 and 10),
  long_40  int check (long_40  between 0 and 10),
  long_50  int check (long_50  between 0 and 10),
  notes text,
  created_at timestamptz not null default now()
);

create table improvements (
  id uuid primary key default gen_random_uuid(),
  text text not null,
  status text not null default 'active' check (status in ('active','done')),
  source_round_id uuid references rounds(id) on delete set null,
  source_session_id uuid references sessions(id) on delete set null,
  created_at timestamptz not null default now(),
  completed_at timestamptz
);

create index rounds_date_idx on rounds(date desc);
create index sessions_date_idx on sessions(date desc);
create index assessments_date_idx on assessments(date desc);
create index improvements_status_idx on improvements(status);
