import { useEffect, useRef } from 'react';
import type { Profile } from '../types';
import { applyTheme, isTheme, storedTheme } from './useTheme';
import { applyTitles, isTitles, storedTitles } from './useTitles';
import { saveUiPrefs } from '../lib/uiPrefs';

/**
 * Accorde l'apparence de l'appareil et celle du profil, une fois par membre connecté :
 * - nouvel appareil (rien de mémorisé ici) : on reprend le choix enregistré sur le profil ;
 * - choix fait sur cet appareil mais absent ou différent sur le profil : on l'enregistre.
 */
export function useUiPrefsSync(profile: Profile | null) {
  const done = useRef<string | null>(null);
  useEffect(() => {
    if (!profile) { done.current = null; return; } // déconnecté : à la reconnexion, on reprend le profil
    if (done.current === profile.id) return;
    done.current = profile.id;
    const localTheme = storedTheme();
    const localTitles = storedTitles();
    if (localTheme === null && localTitles === null) {
      if (profile.ui_prefs_at) {
        if (isTheme(profile.ui_theme)) applyTheme(profile.ui_theme);
        if (isTitles(profile.ui_titles)) applyTitles(profile.ui_titles);
      }
      return;
    }
    if ((localTheme ?? 'ecrin') !== profile.ui_theme || (localTitles ?? 'moderne') !== profile.ui_titles) saveUiPrefs();
  }, [profile]);
}
