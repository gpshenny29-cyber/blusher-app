-- Supabase 대시보드 > SQL Editor 에 통째로 붙여 넣고 Run 하세요.
create table if not exists public.blushers (
  user_id uuid not null default auth.uid() references auth.users(id) on delete cascade,
  id text not null,
  payload jsonb not null,
  updated_at timestamptz not null default now(),
  primary key (user_id, id)
);

alter table public.blushers enable row level security;

create policy "내 행만 읽기"   on public.blushers for select using (auth.uid() = user_id);
create policy "내 행만 추가"   on public.blushers for insert with check (auth.uid() = user_id);
create policy "내 행만 수정"   on public.blushers for update using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "내 행만 삭제"   on public.blushers for delete using (auth.uid() = user_id);
