import { useCallback, useState } from 'react';

export type UiStyle = 'classique' | 'moderne';
const KEY = 'arcora-style';

const read = (): UiStyle => {
  try { return localStorage.getItem(KEY) === 'moderne' ? 'moderne' : 'classique'; } catch { return 'classique'; }
};

/**
 * Style d'interface, indépendant du thème clair ou sombre, mémorisé sur l'appareil :
 * « classique » (verre, Bodoni, par défaut) ou « moderne » (à plat, sans empattement).
 * Appliqué avant l'affichage par le script d'index.html, pour éviter un flash.
 */
export function useStyle() {
  const [uiStyle, setStyleState] = useState<UiStyle>(read);
  const setUiStyle = useCallback((s: UiStyle) => {
    setStyleState(s);
    try { localStorage.setItem(KEY, s); } catch { /* stockage indisponible */ }
    if (s === 'moderne') document.documentElement.setAttribute('data-style', 'moderne');
    else document.documentElement.removeAttribute('data-style');
  }, []);
  return { uiStyle, setUiStyle };
}
