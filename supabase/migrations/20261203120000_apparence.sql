-- =============================================================================
-- Apparence : thème (Écrin, Onyx, Soie) et titres (classiques, modernes) choisis par chaque membre.
-- Le choix reste appliqué depuis l'appareil (localStorage) ; il est aussi enregistré ici pour
-- le retrouver sur un nouvel appareil et pour mesurer, au backoffice, les versions les plus utilisées.
-- NULL = jamais choisi (le membre voit les réglages par défaut : Écrin, titres classiques).
-- (L'ancienne colonne theme_preference, jamais utilisée et à 'system' partout, n'est pas reprise.)
-- =============================================================================

alter table public.profiles add column if not exists ui_theme text;
alter table public.profiles add column if not exists ui_titles text;
alter table public.profiles add column if not exists ui_prefs_at timestamptz;

alter table public.profiles drop constraint if exists profiles_ui_theme_check;
alter table public.profiles add constraint profiles_ui_theme_check check (ui_theme in ('ecrin', 'onyx', 'soie'));
alter table public.profiles drop constraint if exists profiles_ui_titles_check;
alter table public.profiles add constraint profiles_ui_titles_check check (ui_titles in ('classique', 'moderne'));

-- Enregistre le choix du membre connecté (appelé à chaque changement et en fin d'accueil).
create or replace function public.set_my_ui_prefs(p_theme text, p_titles text)
returns void
language sql
security definer
set search_path = ''
as $$
  update public.profiles
     set ui_theme = case when p_theme in ('ecrin', 'onyx', 'soie') then p_theme else ui_theme end,
         ui_titles = case when p_titles in ('classique', 'moderne') then p_titles else ui_titles end,
         ui_prefs_at = now()
   where id = (select auth.uid());
$$;
revoke execute on function public.set_my_ui_prefs(text, text) from public, anon;
grant execute on function public.set_my_ui_prefs(text, text) to authenticated;

-- Backoffice : répartition des membres par thème et titres.
-- « chosen » : a fait un choix (y compris le choix par défaut) ; sinon compté dans les réglages par défaut.
-- « active_30d » : parmi eux, ceux qui ont agi dans l'app ces 30 derniers jours (montre, portage ou photo).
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
           coalesce(pr.ui_titles, 'classique') as titles,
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
