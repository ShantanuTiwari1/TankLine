-- Safely clear only the authenticated user's fuel entries.
-- SECURITY DEFINER avoids client-side DELETE/RLS ambiguity while auth.uid()
-- remains the ownership boundary.
create or replace function public.clear_my_fuel_logs()
returns integer
language plpgsql
security definer
set search_path = public, auth
as $$
declare
  deleted_count integer;
begin
  if auth.uid() is null then
    raise exception 'Authentication required';
  end if;

  delete from public.fuel_logs
  where user_id = auth.uid();

  get diagnostics deleted_count = row_count;
  return deleted_count;
end;
$$;

revoke all on function public.clear_my_fuel_logs() from public;
grant execute on function public.clear_my_fuel_logs() to authenticated;
