-- =============================================================================
-- Magazine, titres des articles « révision » (Search Console, 17 déc. 2026)
-- Requêtes vues : « how often should you service a mechanical watch », « watch service intervals by brand ».
-- Le titre annonce maintenant le tableau par marque déjà présent dans l'article (titre ≤ 70 et description ≤ 165 caractères).
-- Ne s'applique que si le titre d'origine est encore en place : relancer le script ne change rien.
-- =============================================================================

update public.magazine_articles
   set title = $t$How often should you service a mechanical watch? Intervals by brand$t$,
       description = $t$Every 5 to 10 years for most mechanical watches: service intervals by brand (Rolex, Omega, Tudor…), water-resistance checks and warning signs.$t$
 where lang = 'en' and slug = 'automatic-watch-service-interval'
   and title = $t$How often should you service an automatic watch?$t$;

update public.magazine_articles
   set title = $t$Tous les combien réviser sa montre ? Intervalles par marque$t$,
       description = $t$Tous les 5 à 10 ans pour la plupart des montres mécaniques : intervalles par marque (Rolex, Omega, Tudor…), contrôle d'étanchéité et signes d'alerte.$t$
 where lang = 'fr' and slug = 'reviser-montre-automatique'
   and title = $t$Tous les combien faut-il réviser une montre automatique ?$t$;

-- Vérification : les deux lignes doivent afficher le nouveau titre
select lang, slug, title from public.magazine_articles
 where slug in ('automatic-watch-service-interval', 'reviser-montre-automatique');
