-- =============================================================================
-- Titres modernes par défaut : au backoffice, un membre qui n'a jamais choisi
-- est compté dans « titres modernes » (et toujours dans le thème Écrin).
-- =============================================================================

create or replace function public.admin_ui_prefs()
returns json
language plpgsql
stable
security definer
set search_path = ''
as $$
declare r json;
begin
  if not private.is_admin((select auth.uid())) then raise exception 'FORBIDDEN'; end if;
  with p as (
    select coalesce(pr.ui_theme, 'ecrin') as theme,
           coalesce(pr.ui_titles, 'moderne') as titles,
           pr.ui_prefs_at is not null as chosen,
           (exists (select 1 from public.wear_logs l where l.user_id = pr.id and l.created_at >= now() - interval '30 days')
            or exists (select 1 from public.watches w where w.user_id = pr.id and w.created_at >= now() - interval '30 days')
            or exists (select 1 from public.photos ph where ph.user_id = pr.id and ph.created_at >= now() - interval '30 days')) as active
    from public.profiles pr
  )
  select json_build_object(
    'total', (select count(*) from p),
    'chosen', (select count(*) from p where chosen),
    'rows', coalesce((
      select json_agg(json_build_object('theme', theme, 'titles', titles, 'users', users, 'chosen', chosen_n, 'active_30d', active_n)
                      order by users desc)
      from (select theme, titles, count(*) as users, count(*) filter (where chosen) as chosen_n,
                   count(*) filter (where active) as active_n
            from p group by theme, titles) g), '[]'::json)
  ) into r;
  return r;
end;
$$;
revoke execute on function public.admin_ui_prefs() from public, anon;
grant execute on function public.admin_ui_prefs() to authenticated;
