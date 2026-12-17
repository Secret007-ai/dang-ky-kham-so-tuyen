create extension if not exists pgcrypto;
create table if not exists public.applications (
 id uuid primary key default gen_random_uuid(),
 created_at timestamptz not null default now(),
 full_name text not null,
 dob date not null,
 phone text not null,
 email text,
 address text not null,
 education text,
 message text not null,
 status text not null default 'new' check(status in ('new','processing','done'))
);
alter table public.applications enable row level security;
-- Không tạo policy public. Chỉ backend dùng service_role mới được insert.
-- Admin dashboard sẽ dùng Supabase Auth + policy app_metadata.role = admin.