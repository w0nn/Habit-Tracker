-- Run in Supabase SQL Editor in a new project.
create table if not exists public.habits (
  id uuid primary key default gen_random_uuid(),
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  name text not null check (char_length(btrim(name)) between 1 and 80),
  icon text not null default '🌱' check (char_length(icon) <= 16),
  created_at timestamptz not null default now(),
  unique (id, user_id)
);
create table if not exists public.habit_completions (
  habit_id uuid not null,
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  completed_on date not null,
  primary key (habit_id, completed_on),
  foreign key (habit_id, user_id) references public.habits(id, user_id) on delete cascade
);
create index if not exists habits_user_idx on public.habits(user_id);
create index if not exists completions_user_date_idx on public.habit_completions(user_id, completed_on);
alter table public.habits enable row level security;
alter table public.habit_completions enable row level security;
revoke all on public.habits, public.habit_completions from anon;
grant select, insert, delete on public.habits, public.habit_completions to authenticated;
drop policy if exists habits_read_own on public.habits;
create policy habits_read_own on public.habits for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists habits_insert_own on public.habits;
create policy habits_insert_own on public.habits for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists habits_delete_own on public.habits;
create policy habits_delete_own on public.habits for delete to authenticated using ((select auth.uid()) = user_id);
drop policy if exists completions_read_own on public.habit_completions;
create policy completions_read_own on public.habit_completions for select to authenticated using ((select auth.uid()) = user_id);
drop policy if exists completions_insert_own on public.habit_completions;
create policy completions_insert_own on public.habit_completions for insert to authenticated with check ((select auth.uid()) = user_id);
drop policy if exists completions_delete_own on public.habit_completions;
create policy completions_delete_own on public.habit_completions for delete to authenticated using ((select auth.uid()) = user_id);
