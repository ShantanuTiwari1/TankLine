-- Allow each signed-in user to delete only their own fuel log rows.
-- Required by Tankline's "Clear all fuel entries" action.
alter table public.fuel_logs enable row level security;

drop policy if exists "Users can delete own fuel logs" on public.fuel_logs;

create policy "Users can delete own fuel logs"
on public.fuel_logs
for delete
to authenticated
using (auth.uid() = user_id);
