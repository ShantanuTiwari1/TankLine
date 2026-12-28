-- Tankline per-user CRUD permissions.
-- Upserts require both INSERT and UPDATE policies; SELECT is needed to reload rows.
-- Every policy is scoped to the authenticated user's own user_id.

alter table public.vehicles enable row level security;
alter table public.fuel_logs enable row level security;

-- VEHICLES: read
drop policy if exists "Tankline users can read own vehicles" on public.vehicles;
create policy "Tankline users can read own vehicles"
on public.vehicles for select to authenticated
using (auth.uid() = user_id);

-- VEHICLES: create
drop policy if exists "Tankline users can insert own vehicles" on public.vehicles;
create policy "Tankline users can insert own vehicles"
on public.vehicles for insert to authenticated
with check (auth.uid() = user_id);

-- VEHICLES: update
drop policy if exists "Tankline users can update own vehicles" on public.vehicles;
create policy "Tankline users can update own vehicles"
on public.vehicles for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- VEHICLES: delete
drop policy if exists "Tankline users can delete own vehicles" on public.vehicles;
create policy "Tankline users can delete own vehicles"
on public.vehicles for delete to authenticated
using (auth.uid() = user_id);

-- FUEL LOGS: read
drop policy if exists "Tankline users can read own fuel logs" on public.fuel_logs;
create policy "Tankline users can read own fuel logs"
on public.fuel_logs for select to authenticated
using (auth.uid() = user_id);

-- FUEL LOGS: create
drop policy if exists "Tankline users can insert own fuel logs" on public.fuel_logs;
create policy "Tankline users can insert own fuel logs"
on public.fuel_logs for insert to authenticated
with check (auth.uid() = user_id);

-- FUEL LOGS: update
drop policy if exists "Tankline users can update own fuel logs" on public.fuel_logs;
create policy "Tankline users can update own fuel logs"
on public.fuel_logs for update to authenticated
using (auth.uid() = user_id)
with check (auth.uid() = user_id);

-- FUEL LOGS: delete
drop policy if exists "Tankline users can delete own fuel logs" on public.fuel_logs;
create policy "Tankline users can delete own fuel logs"
on public.fuel_logs for delete to authenticated
using (auth.uid() = user_id);

grant select, insert, update, delete on public.vehicles to authenticated;
grant select, insert, update, delete on public.fuel_logs to authenticated;
