-- شغّل الكود ده مرة واحدة من: Supabase Dashboard > SQL Editor > New query

create table if not exists site_content (
  key text primary key,
  value jsonb not null,
  updated_at timestamptz default now()
);

alter table site_content enable row level security;

-- أي حد يقدر يقرأ بيانات الموقع (عشان الموقع يظهر للزوار)
create policy "public can read site content"
on site_content for select
using (true);

-- بس المستخدم اللي عامل login (يعني أنت من لوحة التحكم) هو اللي يقدر يعدّل
create policy "authenticated can write site content"
on site_content for insert
with check (auth.role() = 'authenticated');

create policy "authenticated can update site content"
on site_content for update
using (auth.role() = 'authenticated');
