-- Thay EMAIL_ADMIN@gmail.com bằng email admin rồi chạy 1 lần trong Supabase: SQL Editor → New query → dán → Run
create table if not exists public.responses (
  id bigint generated always as identity primary key,
  created_at timestamptz not null default now(),
  name text not null check (char_length(name) between 1 and 80),
  dept text not null check (dept in ('Media','Content','Design','Account','HR','Sale')),
  freq text not null check (char_length(freq) <= 60),
  uses text[] not null default '{}' check (cardinality(uses) <= 20),
  uses_text text check (char_length(uses_text) <= 300),
  saved text not null check (char_length(saved) <= 40),
  rate smallint not null check (rate between 1 and 5),
  note text check (char_length(note) <= 1500)
);

alter table public.responses enable row level security;

-- Ai cũng gửi được câu trả lời, không cần đăng nhập
grant insert on public.responses to anon, authenticated;
drop policy if exists "anyone can submit" on public.responses;
create policy "anyone can submit" on public.responses
  for insert to anon, authenticated with check (true);

-- Chỉ email admin (đã đăng nhập) mới đọc và xoá được
grant select, delete on public.responses to authenticated;
drop policy if exists "admin reads" on public.responses;
create policy "admin reads" on public.responses
  for select to authenticated using ((auth.jwt() ->> 'email') = 'EMAIL_ADMIN@gmail.com');
drop policy if exists "admin deletes" on public.responses;
create policy "admin deletes" on public.responses
  for delete to authenticated using ((auth.jwt() ->> 'email') = 'EMAIL_ADMIN@gmail.com');
