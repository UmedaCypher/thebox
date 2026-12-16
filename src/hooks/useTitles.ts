import { useCallback, useState } from 'react';
import { saveUiPrefs } from '../lib/uiPrefs';

export type Titles = 'classique' | 'moderne';
// Clé v2 : au passage aux titres modernes par défaut (déc. 2026), les anciens choix sont oubliés
export const TITLES_KEY = 'arcora-titles-v2';

export const isTitles = (v: unknown): v is Titles => v === 'classique' || v === 'moderne';

/** Titres mémorisés sur l'appareil, ou null s'ils n'ont jamais été choisis ici. */
export function storedTitles(): Titles | null {
  try { const v = localStorage.getItem(TITLES_KEY); return isTitles(v) ? v : null; } catch { return null; }
}

/** Applique la typographie des titres à la page et la mémorise sur l'appareil. */
export function applyTitles(v: Titles) {
  try { localStorage.setItem(TITLES_KEY, v); } catch { /* stockage indisponible */ }
  if (v === 'moderne') document.documentElement.setAttribute('data-titles', 'moderne');
  else document.documentElement.removeAttribute('data-titles');
}

/**
 * Typographie des titres : « moderne » (la grotesque du texte, par défaut, plus lisible) ou « classique » (Bodoni).
 * Appliquée avant l'affichage par le script d'index.html.
 */
export function useTitles() {
  const [titles, setTitlesState] = useState<Titles>(() => storedTitles() ?? 'moderne');
  const setTitles = useCallback((v: Titles) => {
    setTitlesState(v);
    applyTitles(v);
    saveUiPrefs();
  }, []);
  return { titles, setTitles };
}
