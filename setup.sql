-- Kontaktlarim: Supabase → SQL Editor → New query → shu matnni qo'ying → Run.

-- 1) Kontaktlar jadvali
create table if not exists public.contacts (
  id          uuid primary key default gen_random_uuid(),
  user_id     uuid not null default auth.uid() references auth.users(id) on delete cascade,
  data        jsonb not null default '{}'::jsonb,
  created_at  timestamptz not null default now(),
  updated_at  timestamptz not null default now()
);
create index if not exists contacts_user_idx on public.contacts(user_id);

-- Kirgan foydalanuvchilarga jadvalga kirish huquqi (yangi loyihalarda avtomatik berilmaydi)
grant select, insert, update, delete on public.contacts to authenticated;

-- Har kim faqat o'z kontaktlarini ko'radi va o'zgartiradi
alter table public.contacts enable row level security;
drop policy if exists "contacts_select_own" on public.contacts;
drop policy if exists "contacts_insert_own" on public.contacts;
drop policy if exists "contacts_update_own" on public.contacts;
drop policy if exists "contacts_delete_own" on public.contacts;
create policy "contacts_select_own" on public.contacts for select to authenticated using (auth.uid() = user_id);
create policy "contacts_insert_own" on public.contacts for insert to authenticated with check (auth.uid() = user_id);
create policy "contacts_update_own" on public.contacts for update to authenticated using (auth.uid() = user_id) with check (auth.uid() = user_id);
create policy "contacts_delete_own" on public.contacts for delete to authenticated using (auth.uid() = user_id);

-- 2) Rasmlar uchun yopiq xotira (har kim faqat o'z papkasiga)
insert into storage.buckets (id, name, public)
values ('photos', 'photos', false)
on conflict (id) do nothing;

drop policy if exists "photos_select_own" on storage.objects;
drop policy if exists "photos_insert_own" on storage.objects;
drop policy if exists "photos_delete_own" on storage.objects;
create policy "photos_select_own" on storage.objects for select to authenticated
  using (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "photos_insert_own" on storage.objects for insert to authenticated
  with check (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);
create policy "photos_delete_own" on storage.objects for delete to authenticated
  using (bucket_id = 'photos' and (storage.foldername(name))[1] = auth.uid()::text);
