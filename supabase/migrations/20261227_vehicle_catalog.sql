-- Tankline vehicle catalogue
-- Run once in Supabase SQL Editor. The Hunter 350 photo is CC BY-SA 4.0.

create table if not exists public.vehicle_catalog (
  id text primary key,
  make text not null,
  model text not null,
  display_name text not null,
  engine_cc integer,
  tank_capacity_l numeric(5,2),
  image_url text,
  image_source_url text,
  image_credit text,
  image_license text,
  active boolean not null default true,
  created_at timestamptz not null default now()
);

alter table public.vehicle_catalog enable row level security;
drop policy if exists "Vehicle catalogue is readable by everyone" on public.vehicle_catalog;
create policy "Vehicle catalogue is readable by everyone"
  on public.vehicle_catalog for select using (active = true);
grant select on public.vehicle_catalog to anon, authenticated;

insert into public.vehicle_catalog
(id, make, model, display_name, engine_cc, tank_capacity_l, image_url, image_source_url, image_credit, image_license)
values (
  'royal-enfield-hunter-350', 'Royal Enfield', 'Hunter 350',
  'Royal Enfield Hunter 350', 349, 13.00,
  'https://thumb.wikimedia.org/wikipedia/commons/thumb/4/42/Hunter_350_side_view_India_Model.png/960px-Hunter_350_side_view_India_Model.png',
  'https://commons.wikimedia.org/wiki/File:Hunter_350_side_view_India_Model.png',
  'Pintu dasaundhi / Wikimedia Commons', 'CC BY-SA 4.0'
)
on conflict (id) do update set
  image_url = excluded.image_url,
  image_source_url = excluded.image_source_url,
  image_credit = excluded.image_credit,
  image_license = excluded.image_license;

alter table public.vehicles
  add column if not exists catalog_id text references public.vehicle_catalog(id),
  add column if not exists image_url text;
