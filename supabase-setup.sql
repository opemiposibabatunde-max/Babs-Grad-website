-- Run once in Supabase > SQL Editor.
create table site_content (id int primary key default 1 check (id=1), data jsonb not null default '{}');
create table gallery (id uuid primary key default gen_random_uuid(), url text, path text, caption text, sort bigint);
create table messages (id uuid primary key default gen_random_uuid(), name text, email text, message text, created_at timestamptz default now());

alter table site_content enable row level security;
alter table gallery enable row level security;
alter table messages enable row level security;

create policy "public read content" on site_content for select using (true);
create policy "public read gallery" on gallery for select using (true);
create policy "admin write content" on site_content for all to authenticated using (true) with check (true);
create policy "admin write gallery" on gallery for all to authenticated using (true) with check (true);
create policy "anyone can send message" on messages for insert to anon, authenticated with check (true);
create policy "admin reads messages" on messages for select to authenticated using (true);

insert into storage.buckets (id, name, public) values ('media','media',true);
create policy "public read media" on storage.objects for select using (bucket_id='media');
create policy "admin upload media" on storage.objects for insert to authenticated with check (bucket_id='media');
create policy "admin update media" on storage.objects for update to authenticated using (bucket_id='media');
create policy "admin delete media" on storage.objects for delete to authenticated using (bucket_id='media');

-- Then: Authentication > Users > Add user (your email + password),
-- and Authentication > Providers > Email > turn OFF "Allow new users to sign up".
