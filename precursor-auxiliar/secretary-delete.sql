grant delete on public.aux_applications to authenticated;
create policy "Auxiliar secretary deletes applications"
  on public.aux_applications for delete to authenticated
  using (exists (
    select 1 from public.aux_committee
    where user_id = (select auth.uid()) and rol = 'secretario'
  ));
