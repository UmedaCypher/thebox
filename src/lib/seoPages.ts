/**
 * Titre et description de chaque page publique de l'app, pour Google et les partages de liens.
 *
 * Utilisé à deux endroits :
 * - le Worker (worker/index.ts) les écrit dans le HTML envoyé, avant tout JavaScript : c'est ce que Google lit ;
 * - l'app (Layout) les remet à jour quand on navigue d'une page à l'autre.
 * Sans eux, toutes les pages de l'app portaient le titre de l'accueil, et Google les prenait pour des doublons.
 *
 * Aucun import ici : le fichier est aussi compilé dans le Worker.
 * Une page ajoutée ici doit aussi figurer dans "run_worker_first" (wrangler.jsonc).
 * Titre : 60 caractères au plus ; description : 120 à 160.
 */
export interface SeoText { title: string; description: string }

export const SEO_PAGES: Record<string, { fr: SeoText; en: SeoText }> = {
  '/galerie': {
    fr: {
      title: 'Galerie de montres au poignet · Arcora',
      description: 'Des montres photographiées au poignet par des collectionneurs. Réglez votre tour de poignet pour voir comment chaque modèle tombe.',
    },
    en: {
      title: 'Watches on the wrist: the gallery · Arcora',
      description: 'Watches photographed on the wrist by collectors. Set your wrist size to see how each model sits before you buy.',
    },
  },
  '/marche': {
    fr: {
      title: 'Marché Arcora : montres à vendre et à échanger',
      description: 'Des montres à vendre ou à échanger directement entre collectionneurs, sans commission. Chaque annonce s’appuie sur le passeport de la montre.',
    },
    en: {
      title: 'Arcora Market: watches for sale and trade',
      description: 'Watches for sale or trade directly between collectors, with no commission. Every listing is backed by the watch’s passport.',
    },
  },
  '/premium': {
    fr: {
      title: 'Arcora Premium : les outils du collectionneur de montres',
      description: 'Collection illimitée, carnet d’entretien, statistiques, suivi de valeur, wishlist et inventaire pour l’assurance : ce que Premium ajoute à Arcora.',
    },
    en: {
      title: 'Arcora Premium: tools for watch collectors',
      description: 'Unlimited collection, service log, statistics, value tracking, wishlist and insurance inventory: what Premium adds to Arcora.',
    },
  },
  '/faq': {
    fr: {
      title: 'Questions fréquentes sur Arcora',
      description: 'Tout ce qu’il faut savoir pour tenir le registre de vos montres, noter ce que vous portez et vendre entre collectionneurs avec Arcora.',
    },
    en: {
      title: 'Arcora FAQ: frequently asked questions',
      description: 'Everything you need to know to keep a record of your watches, log what you wear and sell among collectors with Arcora.',
    },
  },
  '/a-propos': {
    fr: {
      title: 'À propos d’Arcora, l’écrin des collectionneurs de montres',
      description: 'Arcora est né d’une question simple : laquelle de mes montres est-ce que je porte vraiment ? L’histoire de l’app, son nom et vos données.',
    },
    en: {
      title: 'About Arcora, the home of your watch collection',
      description: 'Arcora began with a simple question: which of my watches do I actually wear? The story of the app, its name and how your data is handled.',
    },
  },
  '/contact': {
    fr: {
      title: 'Contacter Arcora',
      description: 'Une question, une idée, un souci avec votre compte : écrivez à l’équipe d’Arcora. Nous répondons nous-mêmes à chaque message.',
    },
    en: {
      title: 'Contact Arcora',
      description: 'A question, an idea or a problem with your account: write to the Arcora team. We answer every message ourselves.',
    },
  },
  '/presse': {
    fr: {
      title: 'Espace presse Arcora, l’app des collectionneurs de montres',
      description: 'Arcora en bref pour les journalistes : registre de collection, calendrier de portage, Marché entre passionnés, modèle et contact presse.',
    },
    en: {
      title: 'Arcora press room: the app for watch collectors',
      description: 'Arcora at a glance for journalists: collection register, wear calendar, collectors’ Market, business model and press contact.',
    },
  },
  '/arcora-vs': {
    fr: {
      title: 'Arcora ou une autre app ? Le comparatif honnête',
      description: 'Suivre une collection de montres : Arcora, Chrono24, WatchCharts, Klokker, WristTrack ou un tableur. Ce que chacun fait, et pour qui.',
    },
    en: {
      title: 'Arcora or another app? An honest comparison',
      description: 'Tracking a watch collection: Arcora, Chrono24, WatchCharts, Klokker, WristTrack or a spreadsheet. What each one does, and who it suits.',
    },
  },
  '/montres-volees': {
    fr: {
      title: 'Montres volées : vérifier un numéro de série · Arcora',
      description: 'Avant d’acheter une montre d’occasion, vérifiez son numéro de série. Les membres d’Arcora y déclarent leurs montres volées.',
    },
    en: {
      title: 'Stolen watches: check a serial number · Arcora',
      description: 'Before buying a pre-owned watch, check its serial number. Arcora members report their stolen watches here.',
    },
  },
};

/** Adresse sans barre finale, pour retrouver la page dans SEO_PAGES. */
export const seoPath = (pathname: string) => pathname.replace(/\/+$/, '') || '/';
