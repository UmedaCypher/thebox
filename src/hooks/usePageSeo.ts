import { useEffect } from 'react';
import { SEO_PAGES, seoPath } from '../lib/seoPages';
import type { Lang } from '../i18n';

/** Titre et description de index.html (accueil et pages sans texte propre). */
const DEFAULT_TITLE = 'Arcora — l\'écrin de votre collection de montres';
const DEFAULT_DESCRIPTION = 'Cataloguez vos montres, notez ce que vous portez chaque jour et partagez vos photos au poignet.';

function setMeta(selector: string, content: string) {
  document.head.querySelector<HTMLMetaElement>(selector)?.setAttribute('content', content);
}

/**
 * Met à jour le titre de l'onglet et la description à chaque changement de page.
 * Les pages publiques prennent leur texte dans SEO_PAGES (le même que le Worker envoie à Google) ;
 * les autres affichent « <nom de la page> · Arcora ».
 * Passeports et profils gardent le titre écrit par le Worker (photo et nom de la montre ou du membre).
 */
export function usePageSeo(pathname: string, lang: Lang, pageName: string) {
  useEffect(() => {
    const path = seoPath(pathname);
    if (/^\/(passeport|profil)\//.test(path)) return;
    const seo = SEO_PAGES[path]?.[lang];
    const title = seo?.title ?? (path === '/' || pageName === 'Arcora' ? DEFAULT_TITLE : `${pageName} · Arcora`);
    const description = seo?.description ?? DEFAULT_DESCRIPTION;
    document.title = title;
    setMeta('meta[name="description"]', description);
    setMeta('meta[property="og:title"]', seo?.title ?? 'Arcora');
    setMeta('meta[property="og:description"]', description);
  }, [pathname, lang, pageName]);
}
