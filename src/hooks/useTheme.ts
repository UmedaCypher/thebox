import { useCallback, useState } from 'react';

export type Theme = 'ecrin' | 'onyx' | 'soie';
const KEY = 'thebox-theme';
/** Couleur de la barre du navigateur, alignée sur le fond de chaque thème */
const BAR: Record<Theme, string> = { ecrin: '#1f0e11', onyx: '#141414', soie: '#efe8dc' };

const read = (): Theme => {
  try {
    const t = localStorage.getItem(KEY);
    return t === 'soie' || t === 'onyx' ? t : 'ecrin';
  } catch { return 'ecrin'; }
};

/** Thème « écrin » (sombre bordeaux, par défaut), « onyx » (sombre neutre) ou « soie » (clair), mémorisé sur l'appareil. */
export function useTheme() {
  const [theme, setThemeState] = useState<Theme>(read);
  const setTheme = useCallback((t: Theme) => {
    setThemeState(t);
    try { localStorage.setItem(KEY, t); } catch { /* stockage indisponible */ }
    if (t === 'ecrin') document.documentElement.removeAttribute('data-theme');
    else document.documentElement.setAttribute('data-theme', t);
    document.querySelector('meta[name="theme-color"]')?.setAttribute('content', BAR[t]);
  }, []);
  return { theme, setTheme };
}
