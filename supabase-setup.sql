-- Run once in Supabase: SQL Editor → New query → paste → Run.
-- One row per account per drill; each signed-in person can only see and change their own rows.
create table if not exists public.progress (
  user_id    uuid        not null references auth.users(id) on delete cascade,
  app        text        not null,
  data       jsonb       not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, app)
);

alter table public.progress enable row level security;

create policy "read own progress"   on public.progress for select to authenticated using ((select auth.uid()) = user_id);
create policy "add own progress"    on public.progress for insert to authenticated with check ((select auth.uid()) = user_id);
create policy "change own progress" on public.progress for update to authenticated using ((select auth.uid()) = user_id) with check ((select auth.uid()) = user_id);
create policy "delete own progress" on public.progress for delete to authenticated using ((select auth.uid()) = user_id);
