-- Colunas de contato e limites geográficos da Arquidiocese inteira.
-- Rode depois de 0001_init.sql e antes de supabase/seed.sql.
-- Idempotente: pode ser executado de novo.

alter table public.places add column if not exists whatsapp text;
alter table public.places add column if not exists facebook text;
alter table public.places add column if not exists pastor text;

alter table public.places drop constraint if exists places_lat_check;
alter table public.places drop constraint if exists places_lng_check;

alter table public.places
  add constraint places_lat_check check (lat between -24.2 and -22.4);

alter table public.places
  add constraint places_lng_check check (lng between -52.2 and -50.8);

create index if not exists places_city_idx on public.places (city);
