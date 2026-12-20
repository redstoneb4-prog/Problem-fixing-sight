-- Paste this into Supabase: SQL Editor -> New query -> Run

create table visits (
  id bigint generated always as identity primary key,
  created_at timestamptz default now(),
  ip text,
  platform text,
  browser text,
  language text
);

alter table visits enable row level security;

-- anyone can add a visit and read the list (nobody can edit or delete)
create policy "anyone can add" on visits for insert to anon with check (true);
create policy "anyone can read" on visits for select to anon using (true);