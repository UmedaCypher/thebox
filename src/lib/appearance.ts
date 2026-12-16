import { THEME_KEY } from '../hooks/useTheme';
import { TITLES_KEY } from '../hooks/useTitles';

/**
 * Remet l'apparence d'origine du site (thème Écrin, titres modernes) et oublie le choix de l'appareil.
 * Appelé à la déconnexion : le site public garde son allure, et le choix du membre revient
 * depuis son profil à la prochaine connexion (useUiPrefsSync).
 */
export function resetAppearance() {
  try { localStorage.removeItem(THEME_KEY); localStorage.removeItem(TITLES_KEY); } catch { /* stockage indisponible */ }
  const root = document.documentElement;
  root.removeAttribute('data-theme');
  root.setAttribute('data-titles', 'moderne');
  document.querySelector('meta[name="theme-color"]')?.setAttribute('content', '#1f0e11');
}
