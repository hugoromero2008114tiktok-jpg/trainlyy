create table public.entrenos (
  id bigint generated always as identity primary key,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  datos jsonb not null,
  created_at timestamptz not null default now()
);
alter table public.entrenos enable row level security;
create policy "propios" on public.entrenos for all to authenticated
  using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
grant select, insert, delete on public.entrenos to authenticated;
