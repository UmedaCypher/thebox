import { supabase } from './supabaseClient';

/**
 * Enregistre le thème et les titres de l'appareil sur le profil du membre connecté :
 * pour les retrouver sur un autre appareil et pour les statistiques du backoffice.
 * Sans connexion, ou avant la mise à jour SQL « apparence », l'appel échoue sans rien bloquer.
 */
export function saveUiPrefs() {
  let theme: string | null = null;
  let titles: string | null = null;
  try { theme = localStorage.getItem('thebox-theme'); titles = localStorage.getItem('arcora-titles-v2'); } catch { /* stockage indisponible */ }
  void supabase.auth.getSession().then(({ data }) => {
    if (!data.session) return;
    return supabase.rpc('set_my_ui_prefs', { p_theme: theme ?? 'ecrin', p_titles: titles ?? 'moderne' });
  }).catch(() => { /* hors ligne ou fonction absente : sans conséquence */ });
}

export interface AdminUiPrefs {
  total: number;
  chosen: number;
  rows: { theme: string; titles: string; users: number; chosen: number; active_30d: number }[];
}

/** Répartition des membres par thème et titres (backoffice) ; null si la mise à jour SQL n'est pas passée. */
export async function getAdminUiPrefs(): Promise<AdminUiPrefs | null> {
  const { data, error } = await supabase.rpc('admin_ui_prefs');
  if (error) return null;
  return data as AdminUiPrefs;
}
