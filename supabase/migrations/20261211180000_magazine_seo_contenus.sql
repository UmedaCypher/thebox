-- =============================================================================
-- Magazine, améliorations SEO (Search Console, décembre 2026)
--  1. Étanchéité : « tableau » dans le titre et l'intertitre, question « étanche 100 m » dans la FAQ.
--  2. Taille de montre : section « Comment mesurer le diamètre », et « corne à corne » au lieu
--     d'« entre-cornes » (l'entrecorne désigne la largeur entre les cornes).
--  3. Révision : tableau des intervalles recommandés par marque (Rolex, Tudor, Omega, Breitling).
--  4. Nouvel article publié : « Vendre sa montre » (FR) / « How to sell a watch » (EN).
-- Chaque modification ne s'applique que si le texte d'origine est encore présent : relancer le script ne change rien.
-- =============================================================================

update public.magazine_articles set title = replace(title, $t$Montre étanche : ce que veulent vraiment dire 30, 100 et 200 m$t$, $t$Montre étanche : le tableau des 30, 50, 100 et 200 m expliqué$t$)
where lang = 'fr' and slug = 'montre-etanche-30m-100m-200m' and strpos(title, $t$Montre étanche : ce que veulent vraiment dire 30, 100 et 200 m$t$) > 0;

update public.magazine_articles set body_md = replace(body_md, $t$## Ce que vous pouvez faire selon l'indication$t$, $t$## Tableau d'étanchéité : ce que vous pouvez faire selon l'indication$t$)
where lang = 'fr' and slug = 'montre-etanche-30m-100m-200m' and strpos(body_md, $t$## Ce que vous pouvez faire selon l'indication$t$) > 0;

update public.magazine_articles set body_md = replace(body_md, $t$### Peut-on se doucher avec une montre étanche ?$t$, $t$### Que veut dire « étanche 100 m » ?

Une montre étanche à 100 m (10 bar) a résisté en laboratoire à une pression équivalant à 100 mètres d'eau. Au quotidien, elle convient à la natation et au snorkeling, couronne vissée et joints en bon état. Pour la plongée avec bouteille, préférez 200 m ou la mention « DIVER'S ».

### Peut-on se doucher avec une montre étanche ?$t$)
where lang = 'fr' and slug = 'montre-etanche-30m-100m-200m' and strpos(body_md, $t$### Peut-on se doucher avec une montre étanche ?$t$) > 0;

update public.magazine_articles set title = replace(title, $t$Watch water resistance: what 30 m, 100 m and 200 m really mean$t$, $t$Watch water resistance chart: what 30 m, 100 m and 200 m mean$t$)
where lang = 'en' and slug = 'watch-water-resistance-explained' and strpos(title, $t$Watch water resistance: what 30 m, 100 m and 200 m really mean$t$) > 0;

update public.magazine_articles set body_md = replace(body_md, $t$## What you can do at each rating$t$, $t$## Water resistance chart: what you can do at each rating$t$)
where lang = 'en' and slug = 'watch-water-resistance-explained' and strpos(body_md, $t$## What you can do at each rating$t$) > 0;

update public.magazine_articles set body_md = replace(body_md, $t$### Can you shower with a water-resistant watch?$t$, $t$### What does 100 m water resistant mean on a watch?

A watch rated to 100 m (10 bar) withstood, in a lab test, a pressure equal to 100 metres of water. In everyday life it's fine for swimming and snorkelling, with the crown screwed down and gaskets in good condition. For scuba diving, choose 200 m or a "DIVER'S" marking.

### Can you shower with a water-resistant watch?$t$)
where lang = 'en' and slug = 'watch-water-resistance-explained' and strpos(body_md, $t$### Can you shower with a water-resistant watch?$t$) > 0;

update public.magazine_articles set description = replace(description, $t$Diamètre, entre-cornes, épaisseur : comment choisir une montre à la bonne taille pour votre tour de poignet, avec un tableau de repères et la méthode pour mesurer.$t$, $t$Diamètre, corne à corne, épaisseur : comment choisir la bonne taille de montre pour votre poignet, avec un tableau de repères et la méthode pour mesurer.$t$)
where lang = 'fr' and slug = 'taille-montre-poignet' and strpos(description, $t$Diamètre, entre-cornes, épaisseur : comment choisir une montre à la bonne taille pour votre tour de poignet, avec un tableau de repères et la méthode pour mesurer.$t$) > 0;

update public.magazine_articles set body_md = replace(body_md, $t$**entre-cornes** (ou *lug-to-lug*)$t$, $t$**corne à corne** (ou *lug-to-lug*)$t$)
where lang = 'fr' and slug = 'taille-montre-poignet' and strpos(body_md, $t$**entre-cornes** (ou *lug-to-lug*)$t$) > 0;

update public.magazine_articles set body_md = replace(body_md, $t$un entre-cornes qui$t$, $t$une longueur corne à corne qui$t$)
where lang = 'fr' and slug = 'taille-montre-poignet' and strpos(body_md, $t$un entre-cornes qui$t$) > 0;

update public.magazine_articles set body_md = replace(body_md, $t$l'entre-cornes$t$, $t$la longueur corne à corne$t$)
where lang = 'fr' and slug = 'taille-montre-poignet' and strpos(body_md, $t$l'entre-cornes$t$) > 0;

update public.magazine_articles set body_md = replace(body_md, $t$## Le chiffre qui compte vraiment$t$, $t$## Comment mesurer le diamètre d'une montre

Le diamètre se mesure **d'un bord à l'autre du boîtier, couronne exclue**, en général de 9 h à 3 h. Un pied à coulisse donne une mesure précise ; une règle suffit pour un ordre d'idée. C'est la valeur qu'indiquent les fabricants : une montre « de 40 mm » mesure 40 mm sans sa couronne.

Trois autres mesures complètent le portrait d'une montre :

| Mesure | Comment la prendre |
|---|---|
| Diamètre | D'un bord à l'autre du boîtier, de 9 h à 3 h, sans la couronne |
| Corne à corne | De l'extrémité d'une corne à celle d'en face, de 12 h à 6 h |
| Épaisseur | Du verre au fond du boîtier, montre vue de profil |
| Entrecorne | Entre les deux cornes, côté intérieur, là où s'attache le bracelet |

Pour une montre coussin ou rectangulaire, le diamètre ne suffit pas : regardez la largeur et la longueur du boîtier. L'entrecorne, elle, sert surtout à choisir un bracelet : notre guide pour [changer le bracelet de sa montre](/magazine/changer-bracelet-montre/) l'explique. Dans Arcora, notez ces mesures dans la fiche de chaque montre : vous comparerez d'un coup d'œil les tailles de votre collection.

## Le chiffre qui compte vraiment$t$)
where lang = 'fr' and slug = 'taille-montre-poignet' and strpos(body_md, $t$## Le chiffre qui compte vraiment$t$) > 0;

update public.magazine_articles set body_md = replace(body_md, $t$## The number that really matters: lug-to-lug$t$, $t$## How to measure your watch size

Case diameter is measured **from one edge of the case to the other, without the crown**, usually from 9 to 3 o'clock. A caliper gives a precise reading; a ruler is enough for a rough idea. It's the figure manufacturers quote: a "40 mm" watch measures 40 mm without its crown.

Three other measurements complete the picture:

| Measurement | How to take it |
|---|---|
| Diameter | Edge to edge across the case, 9 to 3 o'clock, without the crown |
| Lug-to-lug | From the tip of one lug to the tip of the opposite one, 12 to 6 o'clock |
| Thickness | From the crystal to the caseback, seen side-on |
| Lug width | Between the two lugs, on the inside, where the strap attaches |

For a cushion or rectangular watch, diameter isn't enough: look at the case width and length. Lug width is mostly useful for choosing a strap: our guide to [changing a watch strap](/en/magazine/change-watch-strap/) explains it. In Arcora, save these measurements on each watch's page: you'll compare the sizes across your collection at a glance.

## The number that really matters: lug-to-lug$t$)
where lang = 'en' and slug = 'watch-size-for-wrist' and strpos(body_md, $t$## The number that really matters: lug-to-lug$t$) > 0;

update public.magazine_articles set body_md = replace(body_md, $t$## Que se passe-t-il pendant une révision complète ?$t$, $t$## Les intervalles recommandés par marque

Voici ce qu'indiquent quelques grandes marques pour leurs montres mécaniques récentes. Ce sont des repères : la notice de votre montre et son état réel priment.

| Marque | Révision complète recommandée | À noter |
|---|---|---|
| Rolex | Environ tous les 10 ans | Les modèles anciens demandent souvent plus tôt |
| Tudor | Environ tous les 10 ans | Plus tôt si la montre va souvent dans l'eau |
| Omega | Tous les 5 à 8 ans | Contrôle d'étanchéité conseillé chaque année |
| Breitling | Tous les 4 à 6 ans | Entretien intermédiaire conseillé tous les 2 ans |

Les montres anciennes, ou équipées de mouvements plus simples, sont en général à réviser plus souvent, autour de 4 à 6 ans.

## Que se passe-t-il pendant une révision complète ?$t$)
where lang = 'fr' and slug = 'reviser-montre-automatique' and strpos(body_md, $t$## Que se passe-t-il pendant une révision complète ?$t$) > 0;

update public.magazine_articles set body_md = replace(body_md, $t$## What happens during a full service?$t$, $t$## Recommended service intervals by brand

Here's what some major brands recommend for their recent mechanical watches. Treat these as guidelines: your watch's manual and its actual condition come first.

| Brand | Recommended full service | Note |
|---|---|---|
| Rolex | About every 10 years | Older models often need it sooner |
| Tudor | About every 10 years | Sooner if the watch often goes in the water |
| Omega | Every 5 to 8 years | Water-resistance check advised every year |
| Breitling | Every 4 to 6 years | Interim maintenance advised every 2 years |

Vintage watches, or watches with simpler movements, generally need servicing more often, around every 4 to 6 years.

## What happens during a full service?$t$)
where lang = 'en' and slug = 'automatic-watch-service-interval' and strpos(body_md, $t$## What happens during a full service?$t$) > 0;

insert into public.magazine_articles (lang, slug, translation_key, title, description, category, author, body_md, cover_path, cover_alt, cover_caption, status, published_at)
values ('fr', 'vendre-sa-montre', 'sell-a-watch', $t$Vendre sa montre : où, à quel prix et sans se faire avoir$t$, $t$Revendeur, dépôt-vente, plateforme ou vente entre particuliers : comment vendre sa montre au bon prix, la préparer, éviter les arnaques et ce que dit le fisc.$t$, 'Valeur', 'Quentin Mahé',
$t$Vendre une montre, c'est souvent arbitrer entre trois choses : le prix, la rapidité et la tranquillité. Un revendeur vous paie tout de suite, mais moins cher. Une vente entre particuliers rapporte davantage, mais demande du temps et de la prudence. Voici comment choisir, préparer la montre et conclure la vente sans mauvaise surprise.

## Où vendre sa montre ?

| Solution | Prix obtenu | Rapidité | À savoir |
|---|---|---|---|
| Revendeur ou rachat immédiat | Le plus bas | Immédiat | Paiement sûr, aucune démarche |
| Dépôt-vente | Correct, moins la commission | Plusieurs semaines | Le professionnel vend pour vous |
| Grande plateforme en ligne | Bon, moins les frais | Variable | Visibilité forte, frais de vente |
| Vente entre particuliers | Le plus haut | Variable | À vous de sécuriser l'échange |
| Maison de ventes | Variable | Long | Pour les pièces rares ou anciennes |

**Le revendeur** convient si vous voulez de l'argent vite et sans risque. Faites établir plusieurs offres : les écarts sont souvent importants d'un professionnel à l'autre.

**Le dépôt-vente** confie la vente à un professionnel, qui prend une commission. Vous gardez un bon prix sans gérer les acheteurs, mais la montre peut rester plusieurs semaines en vitrine. Lisez le contrat : durée, prix plancher, assurance pendant le dépôt.

**La vente entre particuliers** rapporte le plus, car aucun intermédiaire ne prend de marge. C'est aussi là que se concentrent les arnaques : la suite de ce guide vous dit comment les éviter. Sur le [Marché Arcora](/marche), les annonces sont publiées entre collectionneurs, sans commission, et chaque annonce s'appuie sur la fiche de la montre.

## Préparer la montre avant de la vendre

**Rassemblez la boîte et les papiers.** Garantie, facture, livrets, maillons supplémentaires, étiquettes : une montre complète se vend plus cher et inspire confiance. Notre guide sur [la boîte et les papiers](/magazine/boite-et-papiers-montre/) détaille ce qui compte.

**Retrouvez l'historique d'entretien.** Les factures de révision rassurent l'acheteur. Une révision récente est un vrai argument, mais faire réviser juste avant de vendre n'est pas toujours rentable : comparez le coût de la révision et le prix gagné. Évitez surtout le polissage, qui peut faire baisser la valeur d'une montre de collection.

**Nettoyez sans démonter.** Un chiffon microfibre et, pour une montre étanche en bon état, un peu d'eau tiède sur le bracelet métal suffisent.

**Soignez les photos.** Lumière naturelle, fond neutre, photos du cadran, du fond, des cornes, du fermoir, de la boîte et des papiers. Montrez les défauts : une rayure découverte à la remise fait capoter la vente. Masquez une partie du numéro de série sur les photos publiées.

## Fixer le bon prix

Ne vous fiez pas aux prix affichés dans les annonces : ce sont des prix demandés, pas des prix de vente. Regardez plutôt :

- les montres **réellement vendues**, sur les plateformes qui affichent les ventes conclues et dans les résultats des maisons de ventes ;
- l'**état et la complétude** de votre montre par rapport aux annonces comparables ;
- la **demande du moment** pour la référence : certaines se vendent au-dessus du prix neuf, la plupart en dessous.

Gardez une petite marge de négociation, sans plus : un prix trop haut fait fuir les acheteurs sérieux.

## Vendre entre particuliers sans se faire avoir

- **Ne remettez jamais la montre avant d'avoir l'argent sur votre compte.** Une capture d'écran de virement ne prouve rien : vérifiez dans votre propre banque que la somme est bien arrivée.
- **Méfiez-vous des chèques de banque**, faciles à falsifier. Si l'acheteur y tient, rencontrez-le dans son agence pour qu'il soit émis devant vous.
- **Préférez une remise en main propre dans un lieu sûr** : une agence bancaire, ou chez un horloger qui pourra aussi rassurer l'acheteur sur l'authenticité.
- **Refusez les scénarios compliqués** : acheteur à l'étranger, intermédiaire qui viendra chercher la montre, paiement supérieur au prix « par erreur ».
- **En cas d'envoi**, utilisez un transport assuré pour la valeur réelle, avec signature à la réception, et seulement après le paiement.

Un acheteur sérieux demandera la référence, le numéro de série et des photos récentes : c'est bon signe. Il pourra aussi vérifier que la montre n'est pas déclarée volée, par exemple sur la page [Montres volées](/montres-volees) d'Arcora.

## Et les impôts ?

En France, la vente d'une montre par un particulier peut être imposée lorsque le prix de vente dépasse 5 000 €. Les montres de valeur sont assimilées à des bijoux, et la vente relève alors par défaut de la **taxe forfaitaire sur les objets précieux** : 6 %, plus 0,5 % de CRDS, calculés sur le prix de vente. Si vous pouvez prouver le prix et la date d'achat, vous pouvez opter pour le **régime des plus-values**, qui ne taxe que le gain et tient compte de la durée de détention. Sous 5 000 €, la vente n'est pas imposée. Vérifiez votre cas sur le site officiel economie.gouv.fr ou auprès de votre centre des impôts.

## En résumé

- Revendeur pour la rapidité, vente entre particuliers pour le meilleur prix, dépôt-vente entre les deux.
- Boîte, papiers, factures d'entretien et bonnes photos font monter le prix.
- Fixez le prix d'après les ventes conclues, pas d'après les annonces.
- Jamais de remise avant l'argent sur votre compte, et une rencontre dans un lieu sûr.
- Au-delà de 5 000 €, renseignez-vous sur la fiscalité avant de vendre.

## Questions fréquentes

### Où vendre sa montre au meilleur prix ?

La vente entre particuliers rapporte en général le plus, car aucun intermédiaire ne prend de marge. Elle demande en contrepartie du temps et de la prudence sur le paiement. Un revendeur paie moins, mais immédiatement et sans risque.

### Faut-il faire réviser sa montre avant de la vendre ?

Pas forcément. Une révision récente rassure l'acheteur, mais son coût n'est pas toujours compensé par le prix de vente. Rassemblez plutôt les factures des révisions passées, et évitez le polissage, qui peut faire baisser la valeur d'une montre de collection.

### Peut-on vendre une montre sans boîte ni papiers ?

Oui, mais à un prix plus bas, et l'acheteur demandera davantage de preuves d'authenticité. Une facture, un historique d'entretien ou une expertise chez un horloger compensent en partie l'absence des papiers d'origine.
$t$, 'local:rolex-datejust-cadran-chocolat-bracelet-jubile.webp', $t$Rolex Datejust au cadran chocolat serti de diamants et à la lunette cannelée dorée, sur bracelet Jubilé, posée sur une table en bois$t$, $t$Une montre complète, entretenue et bien photographiée se vend plus vite, et plus cher.$t$, 'published', '2026-12-11')
on conflict (lang, slug) do nothing;

insert into public.magazine_articles (lang, slug, translation_key, title, description, category, author, body_md, cover_path, cover_alt, cover_caption, status, published_at)
values ('en', 'how-to-sell-a-watch', 'sell-a-watch', $t$How to sell a watch: where, at what price, without getting scammed$t$, $t$Dealer, consignment, online platform or private sale: how to sell your watch for the right price, prepare it, avoid scams and what to know about tax.$t$, 'Value', 'Quentin Mahé',
$t$Selling a watch usually means trading off three things: price, speed and peace of mind. A dealer pays you on the spot, but less. A private sale brings in more, but takes time and caution. Here's how to choose, prepare the watch and close the sale without nasty surprises.

## Where to sell your watch

| Option | Price you get | Speed | Good to know |
|---|---|---|---|
| Dealer or instant buyback | Lowest | Immediate | Safe payment, no hassle |
| Consignment | Fair, minus the commission | Several weeks | A professional sells it for you |
| Large online platform | Good, minus the fees | Varies | High visibility, selling fees |
| Private sale | Highest | Varies | Securing the deal is up to you |
| Auction house | Varies | Long | For rare or vintage pieces |

**A dealer** suits you if you want money quickly and with no risk. Get several offers: the gap between two professionals is often large.

**Consignment** hands the sale to a professional, who takes a commission. You keep a good price without dealing with buyers, but the watch may sit in a window for weeks. Read the contract: duration, minimum price, insurance while it's in their hands.

**A private sale** pays the most, because no middleman takes a margin. It's also where scams concentrate: the rest of this guide shows how to avoid them. On the [Arcora Market](/marche), listings are published between collectors with no commission, and every listing is backed by the watch's record.

## Prepare the watch before you sell

**Gather the box and papers.** Warranty card, invoice, booklets, spare links, tags: a complete watch sells for more and inspires trust. Our guide to [box and papers](/en/magazine/watch-box-and-papers/) explains what matters.

**Find the service history.** Service invoices reassure buyers. A recent service is a real selling point, but servicing just before a sale doesn't always pay off: compare the cost of the service with the price you'd gain. Above all, avoid polishing, which can reduce the value of a collector's piece.

**Clean without opening anything.** A microfibre cloth and, for a water-resistant watch in good condition, a little lukewarm water on a metal bracelet are enough.

**Take good photos.** Natural light, a neutral background, shots of the dial, caseback, lugs, clasp, box and papers. Show the flaws: a scratch discovered at handover kills the sale. Hide part of the serial number in published photos.

## Set the right price

Don't trust the prices shown in listings: they're asking prices, not selling prices. Look instead at:

- watches that **actually sold**, on platforms that show completed sales and in auction results;
- your watch's **condition and completeness** compared with similar listings;
- **current demand** for the reference: some sell above retail, most sell below.

Leave a small margin for negotiation, no more: a price that's too high scares off serious buyers.

## Selling privately without getting scammed

- **Never hand over the watch before the money is in your account.** A screenshot of a bank transfer proves nothing: check in your own banking app that the funds have arrived.
- **Be wary of bank cheques and cashier's checks**, which are easy to forge. If the buyer insists, meet at their bank branch so it's issued in front of you.
- **Prefer a handover in person somewhere safe**: a bank branch, or a watchmaker's, where the buyer can also be reassured about authenticity.
- **Turn down complicated stories**: a buyer abroad, a middleman who will collect the watch, an overpayment "by mistake".
- **If you ship**, use a carrier insured for the real value, with signature on delivery, and only after payment.

A serious buyer will ask for the reference, the serial number and recent photos: that's a good sign. They can also check the watch isn't reported stolen, for example on Arcora's [Stolen watches](/montres-volees) page.

## What about tax?

Tax on selling a watch depends on your country. In France, for example, a private sale above €5,000 is taxed by default at a flat 6% plus 0.5% social levy on the sale price, or, if you can prove the purchase price and date, on the capital gain only. Check the rules where you live before a high-value sale.

## In short

- A dealer for speed, a private sale for the best price, consignment in between.
- Box, papers, service invoices and good photos raise the price.
- Price your watch from completed sales, not from listings.
- Never hand over the watch before the money is in your account, and meet somewhere safe.
- For a high-value sale, check the tax rules first.

## Frequently asked questions

### Where can I sell my watch for the best price?

A private sale usually pays the most, because no middleman takes a margin. In return it takes time and care over payment. A dealer pays less, but immediately and with no risk, which suits a quick sale.

### Should I service my watch before selling it?

Not necessarily. A recent service reassures buyers, but its cost isn't always recovered in the sale price. Gather the invoices from past services instead, and avoid polishing, which can lower the value of a collector's watch.

### Can I sell a watch without the box and papers?

Yes, but for less, and buyers will ask for more proof of authenticity. An invoice, a service history or an inspection by a watchmaker partly make up for missing original papers.
$t$, 'local:rolex-datejust-cadran-chocolat-bracelet-jubile.webp', $t$Rolex Datejust with a diamond-set chocolate dial and a fluted gold bezel on a Jubilee bracelet, resting on a wooden table$t$, $t$A complete, well-maintained, well-photographed watch sells faster, and for more.$t$, 'published', '2026-12-11')
on conflict (lang, slug) do nothing;

-- Vérification : la colonne ok doit valoir true sur les 8 lignes.
select slug, lang,
  case slug
    when 'montre-etanche-30m-100m-200m' then strpos(body_md, 'Tableau d''étanchéité') > 0
    when 'watch-water-resistance-explained' then strpos(body_md, 'Water resistance chart') > 0
    when 'taille-montre-poignet' then strpos(body_md, 'Comment mesurer le diamètre') > 0 and strpos(body_md, 'entre-cornes') = 0
    when 'watch-size-for-wrist' then strpos(body_md, 'How to measure your watch size') > 0
    when 'reviser-montre-automatique' then strpos(body_md, 'intervalles recommandés par marque') > 0
    when 'automatic-watch-service-interval' then strpos(body_md, 'service intervals by brand') > 0
    else status = 'published'
  end as ok
from public.magazine_articles
where slug in ('montre-etanche-30m-100m-200m','watch-water-resistance-explained','taille-montre-poignet','watch-size-for-wrist',
  'reviser-montre-automatique','automatic-watch-service-interval','vendre-sa-montre','how-to-sell-a-watch')
order by slug;
