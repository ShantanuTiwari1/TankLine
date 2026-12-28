-- Tankline needs SELECT visibility as well as DELETE permission for PostgREST
-- to delete and return a user's own fuel log rows under RLS.
alter table public.fuel_logs enable row level security;

drop policy if exists "Users can read own fuel logs" on public.fuel_logs;
create policy "Users can read own fuel logs"
on public.fuel_logs
for select
to authenticated
using (auth.uid() = user_id);

drop policy if exists "Users can delete own fuel logs" on public.fuel_logs;
create policy "Users can delete own fuel logs"
on public.fuel_logs
for delete
to authenticated
using (auth.uid() = user_id);
