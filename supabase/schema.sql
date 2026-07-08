-- 로또 추첨 기록 테이블
-- Supabase 대시보드 > SQL Editor에서 이 파일 전체를 실행하세요.

create table if not exists public.lotto_draws (
  id bigint generated always as identity primary key,
  draw_id uuid not null,                -- 한 번의 추첨(여러 장)을 묶는 그룹 ID
  numbers smallint[] not null check (array_length(numbers, 1) = 6),
  bonus smallint not null check (bonus between 1 and 45),
  created_at timestamptz not null default now()
);

create index if not exists lotto_draws_created_at_idx
  on public.lotto_draws (created_at desc);

create index if not exists lotto_draws_draw_id_idx
  on public.lotto_draws (draw_id);

-- RLS: 익명(anon) 키로 조회/저장만 허용, 수정/삭제는 불가
alter table public.lotto_draws enable row level security;

create policy "anon can read draws"
  on public.lotto_draws
  for select
  to anon
  using (true);

create policy "anon can insert draws"
  on public.lotto_draws
  for insert
  to anon
  with check (true);
