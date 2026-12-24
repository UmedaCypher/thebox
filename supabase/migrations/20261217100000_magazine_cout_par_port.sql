-- =============================================================================
-- Magazine : « Coût par port d'une montre : le calculer et s'en servir » (FR + EN), publié.
-- Se relance sans risque : un article déjà présent (même langue, même adresse) n'est pas modifié.
-- =============================================================================

insert into public.magazine_articles (lang, slug, translation_key, title, description, category, author, body_md, cover_path, cover_alt, cover_caption, status, published_at)
values ('fr', 'cout-par-port-montre', 'watch-cost-per-wear', 'Coût par port d''une montre : le calculer et s''en servir', 'Prix d''achat divisé par le nombre de ports : comment calculer le coût par port de vos montres, l''affiner avec la revente et l''utiliser avant d''acheter.', 'Valeur', 'Quentin Mahé',
$md$Deux montres du même prix ne vous coûtent pas la même chose. Celle que vous portez trois jours par semaine se rentabilise vite ; celle qui dort dans son écrin depuis un an vous coûte, chaque fois que vous la sortez, une petite fortune. C'est toute l'idée du coût par port (*cost per wear* en anglais) : ramener le prix d'une montre au nombre de fois où elle a vraiment quitté la boîte. Un chiffre simple, parfois cruel, mais très utile pour piloter une collection.

## La formule de base

Le calcul tient en une ligne :

**Coût par port = prix d'achat ÷ nombre de jours portés**

Un exemple purement arithmétique : une montre achetée 3 000 € et portée 150 jours revient à 20 € par port. Portée 600 jours, elle tombe à 5 €. Portée 10 jours, elle coûte 300 € à chaque sortie.

Deux conséquences découlent immédiatement de cette formule :

- **Le chiffre baisse à chaque port.** Il n'est jamais figé : c'est un compteur qui récompense l'usage.
- **Une montre chère beaucoup portée peut coûter moins cher qu'une montre bon marché oubliée.** Une pièce à quelques centaines d'euros portée une poignée de fois peut afficher un coût par port supérieur à celui de votre montre de tous les jours, pourtant bien plus chère.

Comptez en **jours** plutôt qu'en heures : c'est l'unité la plus simple à noter et la plus parlante. Une montre portée le matin puis remplacée le soir compte pour un jour dans les deux cas.

## Affiner le calcul : la valeur de revente

La formule de base suppose que l'argent dépensé est perdu. Ce n'est pas tout à fait vrai pour une montre, qui se revend. Une version plus fine retient ce que la montre vous coûte réellement :

**Coût net par port = (prix d'achat − valeur de revente estimée) ÷ nombre de jours portés**

Avec cette version, une montre qui garde bien sa valeur peut afficher un coût net par port très faible, voire nul si elle se revend au prix où vous l'avez achetée. À l'inverse, un modèle qui décote fortement reste coûteux même s'il est souvent porté.

Attention : la valeur de revente est une estimation, pas un chiffre acquis. Elle bouge avec le marché, l'état de la montre et la présence de la boîte et des papiers. Tant que vous n'avez pas vendu, prenez-la comme un ordre de grandeur. Notre guide pour [revendre sa montre](/magazine/revendre-montre-occasion/) détaille ce qui fait le prix d'une montre d'occasion.

## Les autres coûts à ne pas oublier

Le prix d'achat n'est pas la seule dépense. Pour un calcul honnête sur la durée, on peut ajouter :

| Poste | À intégrer ? | Pourquoi |
| --- | --- | --- |
| Révision | Oui, pour une mécanique | Une montre automatique ou manuelle demande une révision régulière, à un coût non négligeable. |
| Bracelets de rechange | Si vous en achetez souvent | Plusieurs bracelets peuvent peser autant qu'une petite montre. |
| Assurance | Au-delà d'une certaine valeur | Une extension de contrat ou une police dédiée a un coût annuel. |
| Remplacement de pile | Pour un quartz | Faible, mais récurrent. |
| Frais de vente | Le jour où vous vendez | Commission d'une plateforme ou marge d'un marchand. |

Inutile de tout compter au centime. L'objectif n'est pas la comptabilité parfaite, mais une vision juste de ce que chaque montre vous apporte au regard de ce qu'elle vous coûte.

## À quoi sert vraiment ce chiffre

Le coût par port n'est pas un jugement sur la qualité d'une montre. C'est un outil de décision, utile à trois moments.

**Avant d'acheter.** Posez-vous une question simple : combien de jours par an porterai-je vraiment cette montre ? Si la réponse est « quelques fois », comparez le coût par port attendu avec celui de vos montres actuelles. Une montre habillée réservée aux mariages peut se justifier, mais en connaissance de cause.

**Pour repérer les montres dormantes.** Une montre qui ne sort jamais immobilise de l'argent. La vendre peut financer une pièce que vous porterez davantage. C'est le principe de la règle « une qui rentre, une qui sort », détaillée dans notre article sur [la construction d'une collection cohérente](/magazine/construire-collection-montres/).

**Pour se déculpabiliser.** Le coût par port joue aussi dans l'autre sens. Votre montre la plus chère vous fait peut-être hésiter à chaque port ? Si vous la portez souvent, son coût par port est probablement l'un des plus bas de votre collection. Une belle montre est faite pour être portée.

![Coffret ouvert contenant onze montres : une Seiko 5 GMT, deux Tissot PRX à cadrans noir et vert, deux G-Shock, une Fossil chronographe, une Apple Watch et plusieurs Casio digitales et analogiques](../images/boite-a-montres-seiko-tissot-prx-casio-g-shock.webp "Dans une boîte bien remplie, certaines montres sortent chaque semaine, d'autres presque jamais.")

## Les limites du coût par port

Comme tout indicateur, il a ses angles morts :

- **Il ignore la valeur sentimentale.** La montre d'un grand-père portée une fois par an n'a pas vocation à être « rentable ».
- **Il dépend de données fiables.** Sans noter vos ports au jour le jour, vous surestimerez les montres récentes et oublierez celles du fond du tiroir.
- **Il pénalise les montres de niche.** Une plongeuse que vous ne sortez qu'en vacances aura toujours un coût par port élevé, et elle remplit pourtant son rôle.

Utilisez-le comme un éclairage, pas comme une règle absolue.

## Le coût par port dans Arcora

Arcora fait le calcul pour vous. Renseignez le prix d'achat dans la fiche de chaque montre, puis notez les jours où vous la portez, depuis le calendrier ou en un geste avec le Wrist Check. L'application divise le prix d'achat par le nombre de jours portés et affiche le coût par port de chaque montre, avec l'historique de ses ports.

Elle repère aussi les montres dormantes : celles qui n'ont pas été portées depuis plus de 60 jours, ou jamais portées 30 jours après leur arrivée dans la collection, avec la valeur qu'elles immobilisent. Le détail par montre fait partie des statistiques Premium ; un aperçu gratuit vous montre déjà un chiffre réel, calculé sur votre collection. Et si une montre dort pour de bon, vous pouvez la proposer sur le Marché.

## En résumé

- Coût par port = prix d'achat ÷ nombre de jours portés.
- Pour affiner, retranchez la valeur de revente estimée, en la traitant comme une estimation.
- Ajoutez au besoin révisions, bracelets et assurance pour une vision complète.
- Servez-vous-en avant d'acheter et pour repérer les montres qui dorment.
- Gardez en tête ses limites : la valeur sentimentale ne se divise pas.

## Questions fréquentes

### Comment calculer le coût par port d'une montre ?

Divisez le prix d'achat de la montre par le nombre de jours où vous l'avez portée. Une montre de 1 000 € portée 100 jours revient à 10 € par port. Pour un calcul plus juste, retranchez sa valeur de revente estimée du prix d'achat, et notez vos ports au jour le jour plutôt que de mémoire.

### Quel est un bon coût par port pour une montre ?

Il n'existe pas de seuil universel : tout dépend de votre budget et de l'usage de la montre. Le plus utile est de comparer vos montres entre elles. Celles dont le coût par port est le plus élevé sont souvent celles que vous portez trop peu, et donc les premières candidates à la vente.

### Faut-il compter la révision dans le coût par port ?

Ce n'est pas obligatoire, mais c'est plus honnête pour une montre mécanique, dont la révision régulière représente une dépense réelle. Vous pouvez l'ajouter au prix d'achat au moment où vous la payez. Pour un quartz, les frais d'entretien sont généralement plus faibles et peuvent souvent être négligés.
$md$,
'local:rolex-datejust-41-cadran-vert-poignet-costume.webp', 'Rolex Datejust 41 à cadran vert soleillé, lunette cannelée et bracelet Jubilé en acier, portée au poignet sous la manche d''un costume sombre et d''une chemise blanche', 'Une montre portée chaque semaine voit son coût par port fondre.', 'published', '2026-12-17')
on conflict (lang, slug) do nothing;

insert into public.magazine_articles (lang, slug, translation_key, title, description, category, author, body_md, cover_path, cover_alt, cover_caption, status, published_at)
values ('en', 'watch-cost-per-wear', 'watch-cost-per-wear', 'Watch cost per wear: how to calculate it and use it', 'Purchase price divided by days worn: how to work out the cost per wear of your watches, refine it with resale value and use it before you buy.', 'Value', 'Quentin Mahé',
$md$Two watches with the same price tag don't cost you the same. The one you wear three days a week pays for itself quickly; the one that has been sleeping in its box for a year costs you a small fortune every time you take it out. That is the whole idea behind cost per wear: dividing what a watch cost by the number of times it has actually left the box. A simple figure, sometimes a harsh one, but a very useful way to steer a collection.

## The basic formula

The calculation fits on one line:

**Cost per wear = purchase price ÷ number of days worn**

A purely arithmetical example: a watch bought for €3,000 and worn on 150 days comes to €20 per wear. Worn on 600 days, it drops to €5. Worn on 10 days, it costs €300 every time it goes out.

Two things follow straight from the formula:

- **The figure drops every time you wear the watch.** It is never fixed: it is a counter that rewards use.
- **An expensive watch you wear a lot can cost less than a cheap one you forget.** A piece costing a few hundred euros, worn a handful of times, can show a higher cost per wear than your daily watch, even though the daily watch cost far more.

Count in **days** rather than hours: it is the easiest unit to log and the most meaningful. A watch worn in the morning and swapped in the evening counts as one day either way.

## Refining it: resale value

The basic formula assumes the money you spent is gone. That isn't quite true for a watch, which can be sold. A finer version looks at what the watch really costs you:

**Net cost per wear = (purchase price − estimated resale value) ÷ number of days worn**

With this version, a watch that holds its value well can show a very low net cost per wear, or even zero if it sells for what you paid. Conversely, a model that loses a lot of value stays expensive even if you wear it often.

A word of caution: resale value is an estimate, not money in the bank. It moves with the market, the condition of the watch and whether you still have the box and papers. Until you have actually sold, treat it as a ballpark. Our guide on [how to sell a watch](/en/magazine/how-to-sell-a-watch/) explains what drives the price of a pre-owned watch.

## The other costs to remember

The purchase price isn't the only expense. For an honest figure over time, you can add:

| Item | Include it? | Why |
| --- | --- | --- |
| Servicing | Yes, for a mechanical watch | An automatic or hand-wound watch needs regular servicing, and it isn't cheap. |
| Spare straps | If you buy them often | A few straps can add up to the price of a small watch. |
| Insurance | Above a certain value | A policy extension or a dedicated policy has a yearly cost. |
| Battery changes | For a quartz watch | Small, but recurring. |
| Selling fees | On the day you sell | A platform's commission or a dealer's margin. |

There is no need to count every cent. The goal isn't perfect bookkeeping, but a fair view of what each watch gives you compared with what it costs you.

## What the figure is really for

Cost per wear isn't a verdict on the quality of a watch. It is a decision tool, useful at three moments.

**Before you buy.** Ask yourself a simple question: how many days a year will I really wear this watch? If the answer is "a few", compare the expected cost per wear with that of the watches you already own. A dress watch kept for weddings can be justified, as long as you buy it with your eyes open.

**To spot dormant watches.** A watch that never goes out ties up money. Selling it can fund a piece you will wear more. That is the logic of the "one in, one out" rule, covered in our article on [building a coherent collection](/en/magazine/build-watch-collection/).

**To stop feeling guilty.** Cost per wear works the other way too. Does your most expensive watch make you hesitate every time you put it on? If you wear it often, its cost per wear is probably one of the lowest in your collection. A fine watch is made to be worn.

![Open watch box holding eleven watches: a Seiko 5 GMT, two Tissot PRX with black and green dials, two G-Shocks, a Fossil chronograph, an Apple Watch and several digital and analogue Casios](../images/boite-a-montres-seiko-tissot-prx-casio-g-shock.webp "In a well-filled box, some watches go out every week, others almost never.")

## The limits of cost per wear

Like any metric, it has blind spots:

- **It ignores sentimental value.** A grandfather's watch worn once a year is not meant to "pay for itself".
- **It depends on reliable data.** If you don't log your wears day by day, you will overestimate your newest watches and forget the ones at the back of the drawer.
- **It penalises niche watches.** A dive watch you only take on holiday will always have a high cost per wear, yet it does its job.

Use it as a guide, not as an absolute rule.

## Cost per wear in Arcora

Arcora does the maths for you. Enter the purchase price on each watch's card, then log the days you wear it, from the calendar or in one tap with the Wrist Check. The app divides the purchase price by the number of days worn and shows the cost per wear of each watch, along with its wear history.

It also flags dormant watches: those not worn for more than 60 days, or never worn 30 days after joining the collection, together with the value they tie up. The per-watch breakdown is part of the Premium stats; a free preview already shows you one real figure, calculated from your collection. And if a watch is asleep for good, you can list it on the Market.

## In short

- Cost per wear = purchase price ÷ number of days worn.
- To refine it, subtract the estimated resale value, and treat that value as an estimate.
- Add servicing, straps and insurance if you want the full picture.
- Use it before you buy and to spot the watches that never leave the box.
- Keep its limits in mind: sentimental value can't be divided.

## Frequently asked questions

### How do you calculate the cost per wear of a watch?

Divide the watch's purchase price by the number of days you have worn it. A €1,000 watch worn on 100 days comes to €10 per wear. For a fairer figure, subtract its estimated resale value from the purchase price, and log your wears day by day rather than from memory.

### What is a good cost per wear for a watch?

There is no universal threshold: it depends on your budget and on how you use the watch. The most useful thing is to compare your watches with each other. The ones with the highest cost per wear are often those you wear too little, and therefore the first candidates for sale.

### Should servicing be included in cost per wear?

It isn't required, but it is more honest for a mechanical watch, whose regular servicing is a real expense. You can add it to the purchase price when you pay for it. For a quartz watch, upkeep costs are generally lower and can often be left out of the calculation.
$md$,
'local:rolex-datejust-41-cadran-vert-poignet-costume.webp', 'Rolex Datejust 41 with a green sunburst dial, fluted bezel and steel Jubilee bracelet, worn on the wrist under the sleeve of a dark suit and white shirt', 'Wear a watch every week and its cost per wear melts away.', 'published', '2026-12-17')
on conflict (lang, slug) do nothing;
