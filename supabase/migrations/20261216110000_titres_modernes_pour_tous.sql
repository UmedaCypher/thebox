-- =============================================================================
-- Passage de tous les membres aux titres modernes (déc. 2026).
-- Beaucoup de « classique » avaient été enregistrés par défaut à l'accueil, sans vrai choix.
-- L'app oublie aussi l'ancien choix mémorisé sur chaque appareil (clé arcora-titles-v2).
-- Les membres peuvent toujours revenir aux titres classiques dans Profil → Apparence.
-- =============================================================================

update public.profiles
   set ui_titles = 'moderne'
 where ui_titles = 'classique';
