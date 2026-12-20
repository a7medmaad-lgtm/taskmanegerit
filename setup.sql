-- انسخ هذا الملف كاملاً والصقه في Supabase > SQL Editor ثم اضغط Run

-- 1) جدول المهام
create table if not exists public.tasks (
  id          text primary key,
  user_id     uuid not null default auth.uid() references auth.users(id) on delete cascade,
  title       text not null,
  notes       text default '',
  due         date,
  prio        smallint default 2,        -- 1 منخفضة، 2 عادية، 3 عالية
  done        boolean default false,
  done_at     timestamptz,
  created_at  timestamptz default now()
);

-- 2) الحماية: كل مستخدم يرى ويعدّل مهامه فقط
alter table public.tasks enable row level security;

drop policy if exists "read own"   on public.tasks;
drop policy if exists "insert own" on public.tasks;
drop policy if exists "update own" on public.tasks;
drop policy if exists "delete own" on public.tasks;

create policy "read own"   on public.tasks for select using (auth.uid() = user_id);
create policy "insert own" on public.tasks for insert with check (auth.uid() = user_id);
create policy "update own" on public.tasks for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "delete own" on public.tasks for delete using (auth.uid() = user_id);

-- 3) التحديث المباشر بين الأجهزة
alter publication supabase_realtime add table public.tasks;
