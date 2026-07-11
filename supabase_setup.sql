-- =========================================================
-- SETUP TABEL "dreams" UNTUK APLIKASI DREAM JOURNAL
-- Jalankan script ini di Supabase Dashboard > SQL Editor
-- =========================================================

create extension if not exists "uuid-ossp";

create table if not exists public.dreams (
  id          uuid primary key default uuid_generate_v4(),
  title       text not null,
  description text not null,
  mood        text not null default 'Aneh',
  dream_date  date not null default current_date,
  is_lucid    boolean not null default false,
  tags        text[] not null default '{}',
  created_at  timestamptz not null default now()
);

-- Aktifkan Row Level Security
alter table public.dreams enable row level security;

-- ---------------------------------------------------------
-- MODE DEMO/BELAJAR (tanpa login user):
-- Izinkan siapa saja (anon key) untuk CRUD penuh.
-- Cocok untuk testing cepat, TAPI TIDAK aman untuk produksi.
-- ---------------------------------------------------------
create policy "Public can read dreams"
  on public.dreams for select
  using (true);

create policy "Public can insert dreams"
  on public.dreams for insert
  with check (true);

create policy "Public can update dreams"
  on public.dreams for update
  using (true);

create policy "Public can delete dreams"
  on public.dreams for delete
  using (true);

-- ---------------------------------------------------------
-- (OPSIONAL) MODE PRODUKSI DENGAN AUTH:
-- Jika nanti kamu menambahkan Supabase Auth dan kolom
-- user_id uuid references auth.users(id), ganti policy di atas
-- dengan versi yang membatasi data per-user, contoh:
--
-- alter table public.dreams add column user_id uuid references auth.users(id);
--
-- create policy "Users manage their own dreams"
--   on public.dreams for all
--   using (auth.uid() = user_id)
--   with check (auth.uid() = user_id);
-- ---------------------------------------------------------
