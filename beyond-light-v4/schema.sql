-- Run once in a new Supabase project. Replace UUID below with your Auth user UUID.
create table public.site_admins (id uuid primary key references auth.users(id));
alter table public.site_admins enable row level security;
create policy admin_self on public.site_admins for select to authenticated using (id=auth.uid());
grant select on public.site_admins to authenticated;
insert into public.site_admins values ('00000000-0000-0000-0000-000000000000'); -- REPLACE before running
create table public.site_entries (
 id text primary key, type text not null check(type in ('article','project','photo','note')),
 title text not null, title_en text default '', body text default '', body_en text default '',
 url text default '', image text default '' check(octet_length(image)<=4200000),
 stage text default 'seed' check(stage in ('seed','growing','evergreen')),
 tags text default '', links text default '', published boolean not null default false,
 date timestamptz not null default now()
);
alter table public.site_entries enable row level security;
grant select on public.site_entries to anon, authenticated;
grant insert,update,delete on public.site_entries to authenticated;
create policy public_read on public.site_entries for select to anon,authenticated using (published);
create policy admin_all on public.site_entries for all to authenticated using (exists(select 1 from public.site_admins where id=auth.uid())) with check (exists(select 1 from public.site_admins where id=auth.uid()));
