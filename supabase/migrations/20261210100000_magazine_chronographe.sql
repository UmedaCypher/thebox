-- =============================================================================
-- Magazine : « Chronographe : comment l'utiliser et lire ses compteurs » (FR + EN), publié.
-- Se relance sans risque : un article déjà présent (même langue, même adresse) n'est pas modifié.
-- =============================================================================

insert into public.magazine_articles (lang, slug, translation_key, title, description, category, author, body_md, cover_path, cover_alt, cover_caption, status, published_at)
values ('fr', 'chronographe-montre-comment-utiliser', 'chronograph-guide', 'Chronographe : comment l''utiliser et lire ses compteurs', 'Poussoirs, compteurs, tachymètre, flyback, rattrapante : comment fonctionne une montre chronographe, comment la lire et les gestes qui la préservent.', 'Guides', 'Quentin Mahé',
$md$Deux poussoirs autour de la couronne, trois petits compteurs sur le cadran, et vous ne vous en servez jamais ? C'est un chronographe. Bien compris, il est utile au quotidien : cuisson, parcmètre, footing. Voici comment il fonctionne, comment le lire et comment l'utiliser sans l'abîmer.

## Chronographe ou chronomètre : ne pas confondre

- Un **chronographe** est une montre qui **mesure une durée** : on la démarre, on l'arrête, on la remet à zéro, indépendamment de l'heure affichée.
- Un **chronomètre** est une montre **précise**, dont le mouvement a passé un test officiel de précision, comme celui du COSC en Suisse.

Une montre peut être l'un, l'autre ou les deux. Sur la seconde notion, lisez notre guide sur [la précision d'une montre mécanique](/magazine/precision-montre-mecanique/).

## Les poussoirs : démarrer, arrêter, remettre à zéro

Sur la plupart des chronographes, tout tient en deux boutons :

1. **Poussoir du haut (vers 2 h)** : une pression lance le chronographe, une deuxième l'arrête, une troisième le relance là où il s'était arrêté.
2. **Poussoir du bas (vers 4 h)** : une fois le chronographe arrêté, il remet toutes les aiguilles du chronographe à zéro.

La règle d'or : **arrêter avant de remettre à zéro**. Forcer sur le poussoir du bas en marche sollicite inutilement le mécanisme ; seul le flyback, décrit plus bas, est conçu pour ce geste.

Il existe aussi des **monopoussoirs** : un seul bouton, souvent intégré à la couronne, enchaîne départ, arrêt et remise à zéro, toujours dans cet ordre.

![Chronographe Tissot Tradition à boîtier or rose et cadran blanc, avec ses deux poussoirs et sa couronne, sur bracelet cuir marron](../images/tissot-tradition-chronographe-or-rose.webp "Deux poussoirs encadrent la couronne : départ et arrêt en haut, remise à zéro en bas.")

## Lire les compteurs

| Indicateur | Ce qu'il mesure | Où le trouver le plus souvent |
| --- | --- | --- |
| Grande aiguille centrale | Les secondes du chronographe | Au centre, immobile à 12 h tant que le chronographe est à l'arrêt |
| Compteur des minutes | Les minutes écoulées, souvent jusqu'à 30 ou 60 | Sur l'un des petits cadrans, souvent à 3 h ou 12 h |
| Compteur des heures | Les heures écoulées, souvent jusqu'à 12 | Sur un autre petit cadran, souvent à 6 h |
| Petite seconde | Les secondes de l'heure courante, qui tournent en permanence | Sur un petit cadran, souvent à 9 h |

Le piège classique : confondre la **petite seconde**, qui tourne en permanence, avec un **compteur du chronographe**. Lancez le chronographe et regardez ce qui se met en route.

Pour lire une durée, additionnez : heures au compteur des heures, puis minutes au compteur des minutes, puis secondes avec la grande aiguille. Sur une Speedmaster comme celle de notre photo, la petite seconde est à 9 h, le compteur 30 minutes à 3 h et le compteur 12 heures à 6 h.

## Les échelles autour du cadran

Beaucoup de chronographes portent une échelle graduée sur la lunette ou le rehaut. Elle se lit avec la trotteuse du chronographe.

**Le tachymètre** sert à calculer une vitesse moyenne sur une distance connue, en général un kilomètre. Lancez le chronographe au début du kilomètre, arrêtez-le à la fin, puis lisez le chiffre en face de la trotteuse : c'est la vitesse en kilomètres par heure. Un kilomètre parcouru en 45 secondes donne 80 km/h, puisque 3 600 divisé par 45 font 80. L'échelle commence en général à 60, soit un kilomètre en une minute : au-delà d'une minute, elle ne sert plus pour un kilomètre.

**Le télémètre** estime la distance d'un phénomène à la fois visible et audible, comme un orage. On lance le chronographe à l'éclair, on l'arrête au tonnerre, et l'échelle donne la distance en s'appuyant sur la vitesse du son.

**Le pulsomètre** sert à mesurer un pouls. L'échelle indique sur combien de pulsations compter, souvent 15 ou 30 : on démarre, on compte ce nombre de battements, on arrête, et l'aiguille indique directement les battements par minute.

## Flyback et rattrapante : deux complications en plus

**Le flyback**, ou retour en vol, permet de remettre à zéro et de relancer le chronographe **d'une seule pression** sur le poussoir du bas, sans l'arrêter d'abord.

**La rattrapante** ajoute une deuxième trotteuse superposée à la première. Elle permet de mesurer un temps intermédiaire, ou deux durées qui commencent ensemble, sans arrêter le chronométrage principal.

## Mécanique ou quartz : ce qui change

Les **chronographes à quartz** sont précis et abordables. Les laisser tourner use la pile plus vite : arrêtez-les quand vous ne vous en servez pas.

Les **chronographes mécaniques** sont plus complexes. Deux critères les distinguent :

- **la commande** : roue à colonnes ou came (on parle aussi de navette). La roue à colonnes est réputée pour un toucher plus doux des poussoirs ; la came est plus simple à produire ;
- **l'embrayage** : horizontal ou vertical. Un embrayage vertical évite le petit sursaut de la trotteuse au démarrage, et il est mieux adapté à un chronographe qu'on laisse tourner longtemps. Sur un embrayage horizontal, mieux vaut ne pas le laisser tourner en continu.

Dans le doute, consultez la notice de votre calibre, et notez-le dans le champ Calibre de la fiche de votre montre dans Arcora pour le retrouver en un instant.

## Les bons gestes pour préserver un chronographe

- **Arrêtez avant de remettre à zéro**, sauf flyback.
- **N'actionnez pas les poussoirs sous l'eau**, sauf si le fabricant l'autorise explicitement. Si les poussoirs se vissent, revissez-les avant de nager. Notre guide sur [l'étanchéité des montres](/magazine/montre-etanche-30m-100m-200m/) détaille les pièges.
- **Faites fonctionner le chronographe de temps en temps** sur une montre mécanique peu portée, sans le laisser tourner en permanence si son calibre n'est pas prévu pour.
- **Surveillez les signes d'usure** : trotteuse qui ne revient pas exactement à zéro, poussoir mou ou dur, compteur des minutes qui saute mal. C'est le moment de consulter un horloger.

Un chronographe mécanique compte bien plus de pièces qu'une trois aiguilles, et sa révision coûte en général plus cher. Dans l'onglet Entretien d'Arcora, enregistrez chaque révision avec la date, l'horloger et le coût.

## En résumé

- Chronographe = mesure de durée ; chronomètre = précision certifiée.
- Poussoir du haut : départ, arrêt, reprise. Poussoir du bas : remise à zéro, chronographe arrêté.
- Les compteurs se lisent en additionnant heures, minutes et secondes du chronographe ; la petite seconde, elle, tourne en permanence.
- Le tachymètre donne une vitesse sur un kilomètre, le télémètre une distance, le pulsomètre un pouls.
- Le flyback se remet à zéro en marche ; la rattrapante mesure des temps intermédiaires.
- Pas de poussoir sous l'eau sans l'accord du fabricant.

## Questions fréquentes

### Peut-on laisser tourner un chronographe en permanence ?

Sur un chronographe à quartz, cela use la pile plus vite. Sur un chronographe mécanique, tout dépend du calibre : ceux à embrayage vertical le supportent mieux, ceux à embrayage horizontal s'usent davantage et perdent un peu de réserve de marche. Dans le doute, arrêtez-le et remettez-le à zéro quand vous ne vous en servez pas.

### Pourquoi la trotteuse de mon chronographe ne revient-elle pas à zéro ?

Sur un chronographe à quartz, un réglage des aiguilles est souvent possible et décrit dans la notice. Sur un mécanique, c'est le signe d'un mécanisme qui demande l'intervention d'un horloger : marteau de remise à zéro, cœur ou aiguille à ajuster. Ne forcez pas sur le poussoir, faites-la contrôler.

### À quoi sert l'échelle tachymètre de ma montre ?

Elle calcule une vitesse moyenne sur une distance connue, en général un kilomètre. Lancez le chronographe au départ, arrêtez-le à l'arrivée et lisez le chiffre en face de la trotteuse : c'est la vitesse en km/h. Un kilomètre en 45 secondes correspond ainsi à 80 km/h.
$md$,
'local:omega-speedmaster-lunette-tachymetre-poignet.webp', 'Omega Speedmaster Professional au poignet, cadran argenté, trois compteurs cerclés de cuivre, poussoirs dorés et lunette tachymètre verte', 'Trois compteurs, deux poussoirs, une lunette tachymètre : le chronographe dans sa forme la plus classique.', 'published', '2026-12-10')
on conflict (lang, slug) do nothing;

insert into public.magazine_articles (lang, slug, translation_key, title, description, category, author, body_md, cover_path, cover_alt, cover_caption, status, published_at)
values ('en', 'how-to-use-chronograph-watch', 'chronograph-guide', 'How to use a chronograph watch: pushers, sub-dials, tachymeter', 'Pushers, sub-dials, tachymeter, flyback, split-seconds: how a chronograph watch works, how to read it and the habits that keep it healthy.', 'Guides', 'Quentin Mahé',
$md$Two pushers around the crown, three small sub-dials on the face, and you never use them? That is a chronograph. Once understood, it is genuinely useful: cooking, parking meters, a run. Here is how it works, how to read it and how to use it without wearing it out.

## Chronograph vs chronometer: not the same thing

- A **chronograph** is a watch that **measures elapsed time**: you start it, stop it and reset it, independently of the time of day.
- A **chronometer** is an **accurate** watch whose movement has passed an official precision test, such as the COSC test in Switzerland.

A watch can be one, the other or both. On the second idea, read our guide to [mechanical watch accuracy](/en/magazine/mechanical-watch-accuracy/).

## The pushers: start, stop, reset

On the vast majority of chronographs, the controls come down to two buttons:

1. **Top pusher (around 2 o'clock)**: one press starts the chronograph, a second stops it, a third restarts it from where it stopped.
2. **Bottom pusher (around 4 o'clock)**: once the chronograph is stopped, it sends all the chronograph hands back to zero.

The golden rule: **stop before you reset**. Forcing the bottom pusher while running puts needless stress on the mechanism; only the flyback, described below, is designed for that move.

There are also **monopusher** chronographs: a single button, often built into the crown, cycles through start, stop and reset, always in that order.

![Tissot Tradition chronograph with a rose gold case and white dial, showing its two pushers and crown, on a brown leather strap](../images/tissot-tradition-chronographe-or-rose.webp "Two pushers flank the crown: start and stop at the top, reset at the bottom.")

## Reading the sub-dials

| Indicator | What it measures | Where it usually sits |
| --- | --- | --- |
| Large central hand | Chronograph seconds | In the centre, parked at 12 while the chronograph is stopped |
| Minute counter | Elapsed minutes, often up to 30 or 60 | On one of the sub-dials, often at 3 or 12 o'clock |
| Hour counter | Elapsed hours, often up to 12 | On another sub-dial, often at 6 o'clock |
| Small seconds | Running seconds of the time of day, always moving | On a sub-dial, often at 9 o'clock |

The classic trap is mixing up the **small seconds**, which run all the time and belong to the time of day, with the **chronograph counters**. To tell them apart, start the chronograph and watch what begins to move.

To read a duration, add it up: hours on the hour counter, then minutes on the minute counter, then seconds with the large central hand. On a Speedmaster like the one in our photo, the small seconds sit at 9, the 30-minute counter at 3 and the 12-hour counter at 6.

## The scales around the dial

Many chronographs carry a graduated scale on the bezel or the flange. You read it with the chronograph seconds hand.

**The tachymeter** calculates average speed over a known distance, usually one kilometre or one mile. Start the chronograph at the beginning of the distance, stop it at the end, and read the number opposite the seconds hand: that is your speed in units per hour. A kilometre covered in 45 seconds gives 80 km/h, because 3,600 divided by 45 is 80. The scale usually starts at 60, meaning one unit of distance per minute: beyond one minute, it no longer works for a single unit.

**The telemeter** estimates the distance of something you can both see and hear, such as a thunderstorm. Start the chronograph at the flash, stop it at the thunder, and the scale gives the distance based on the speed of sound.

**The pulsometer** measures a heart rate. The scale tells you how many beats to count, often 15 or 30: start, count that number of beats, stop, and the hand points straight to beats per minute.

## Flyback and split-seconds: two extra complications

**The flyback** lets you reset and restart the chronograph **with a single press** of the bottom pusher, without stopping it first.

**The split-seconds**, or rattrapante, adds a second seconds hand stacked on the first. It lets you time an intermediate split, or two events that start together, without stopping the main timing.

## Mechanical or quartz: what changes

**Quartz chronographs** are accurate, affordable and often able to time fractions of a second. Leaving the chronograph running drains the battery faster, so it is better to stop it when you are not using it.

**Mechanical chronographs**, automatic or hand-wound, are more complex. Two features are often used to describe them:

- **the control system**: column wheel or cam (also called a shuttle). Column wheels have a reputation for a smoother pusher feel; cams are simpler to produce;
- **the clutch**: horizontal or vertical. A vertical clutch avoids the small jump of the seconds hand at start-up and is better suited to a chronograph left running for long periods. With a horizontal clutch, it is best not to leave it running all the time.

When in doubt, check your movement's documentation. Note it in the Calibre field of your watch's page in Arcora to find it in seconds.

## Good habits that protect a chronograph

- **Stop before you reset**, unless it is a flyback.
- **Do not press the pushers underwater** unless the manufacturer explicitly allows it. A pushed-in button can let water in, even on a water-resistant watch. If the pushers screw down, screw them back before swimming. Our guide to [watch water resistance](/en/magazine/watch-water-resistance-explained/) covers the common traps.
- **Run the chronograph from time to time** on a mechanical watch you rarely wear, without leaving it on permanently if its movement is not designed for that.
- **Watch for signs of wear**: a seconds hand that does not return exactly to zero, a mushy or stiff pusher, a minute counter that jumps unevenly. That is the moment to see a watchmaker.

A mechanical chronograph has far more parts than a three-hand watch, and servicing it usually costs more. In Arcora's Service tab, log every service with the date, the watchmaker and the cost.

## In short

- Chronograph = measuring elapsed time; chronometer = certified accuracy.
- Top pusher: start, stop, restart. Bottom pusher: reset, with the chronograph stopped.
- Read the counters by adding chronograph hours, minutes and seconds; the small seconds run all the time.
- The tachymeter gives a speed over a known distance, the telemeter a distance, the pulsometer a heart rate.
- A flyback resets on the fly; a split-seconds times intermediate splits.
- No pushers underwater without the manufacturer's approval.

## Frequently asked questions

### Can I leave a chronograph running all the time?

On a quartz chronograph, it drains the battery faster. On a mechanical one, it depends on the movement: vertical-clutch designs handle it better, while horizontal-clutch designs wear more and lose some power reserve. When in doubt, stop and reset the chronograph whenever you are not actually timing something.

### Why doesn't my chronograph seconds hand return to zero?

On a quartz chronograph, the hands can often be realigned using a procedure described in the manual. On a mechanical one, it means the mechanism needs a watchmaker: the reset hammer, heart cam or hand may need adjusting. Do not force the pusher; have the watch checked instead before the problem gets worse.

### What is the tachymeter scale on my watch for?

It calculates average speed over a known distance, usually one kilometre or one mile. Start the chronograph at the beginning, stop it at the end and read the number opposite the seconds hand: that is your speed per hour. One kilometre in 45 seconds therefore equals 80 km/h on the scale.
$md$,
'local:omega-speedmaster-lunette-tachymetre-poignet.webp', 'Omega Speedmaster Professional on the wrist, silver dial, three copper-ringed sub-dials, gold pushers and a green tachymeter bezel', 'Three sub-dials, two pushers, a tachymeter bezel: the chronograph in its most classic form.', 'published', '2026-12-10')
on conflict (lang, slug) do nothing;
