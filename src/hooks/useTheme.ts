import { useCallback, useState } from 'react';
import { saveUiPrefs } from '../lib/uiPrefs';

export type Theme = 'ecrin' | 'onyx' | 'soie';
export const THEME_KEY = 'thebox-theme';
/** Couleur de la barre du navigateur, alignée sur le fond de chaque thème */
const BAR: Record<Theme, string> = { ecrin: '#1f0e11', onyx: '#141414', soie: '#efe8dc' };

export const isTheme = (v: unknown): v is Theme => v === 'ecrin' || v === 'onyx' || v === 'soie';

/** Thème mémorisé sur l'appareil, ou null s'il n'a jamais été choisi ici. */
export function storedTheme(): Theme | null {
  try { const t = localStorage.getItem(THEME_KEY); return isTheme(t) ? t : null; } catch { return null; }
}

/** Applique le thème à la page et le mémorise sur l'appareil. */
export function applyTheme(t: Theme) {
  try { localStorage.setItem(THEME_KEY, t); } catch { /* stockage indisponible */ }
  if (t === 'ecrin') document.documentElement.removeAttribute('data-theme');
  else document.documentElement.setAttribute('data-theme', t);
  document.querySelector('meta[name="theme-color"]')?.setAttribute('content', BAR[t]);
}

/** Thème « écrin » (sombre bordeaux, par défaut), « onyx » (sombre neutre) ou « soie » (clair). */
export function useTheme() {
  const [theme, setThemeState] = useState<Theme>(() => storedTheme() ?? 'ecrin');
  const setTheme = useCallback((t: Theme) => {
    setThemeState(t);
    applyTheme(t);
    saveUiPrefs();
  }, []);
  return { theme, setTheme };
}
