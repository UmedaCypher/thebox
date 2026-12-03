import { useCallback, useState } from 'react';

export type Titles = 'classique' | 'moderne';
const KEY = 'arcora-titles';

const read = (): Titles => {
  try { return localStorage.getItem(KEY) === 'moderne' ? 'moderne' : 'classique'; } catch { return 'classique'; }
};

/**
 * Typographie des titres, mémorisée sur l'appareil : « classique » (Bodoni, par défaut)
 * ou « moderne » (la grotesque du texte). Appliquée avant l'affichage par le script d'index.html.
 */
export function useTitles() {
  const [titles, setTitlesState] = useState<Titles>(read);
  const setTitles = useCallback((v: Titles) => {
    setTitlesState(v);
    try { localStorage.setItem(KEY, v); } catch { /* stockage indisponible */ }
    if (v === 'moderne') document.documentElement.setAttribute('data-titles', 'moderne');
    else document.documentElement.removeAttribute('data-titles');
  }, []);
  return { titles, setTitles };
}
