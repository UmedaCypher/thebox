-- =============================================================================
-- Magazine : « Montre magnétisée : symptômes, test et démagnétisation » (FR + EN), publié.
-- Se relance sans risque : un article déjà présent (même langue, même adresse) n'est pas modifié.
-- =============================================================================

insert into public.magazine_articles (lang, slug, translation_key, title, description, category, author, body_md, cover_path, cover_alt, cover_caption, status, published_at)
values ('fr', 'montre-magnetisee-demagnetiser', 'magnetized-watch', 'Montre magnétisée : symptômes, test et démagnétisation', 'Votre montre mécanique avance soudain de plusieurs minutes par jour ? Elle est peut-être aimantée. Comment le vérifier, la démagnétiser et éviter que ça recommence.', 'Entretien', 'Quentin Mahé',
$md$Hier encore, votre montre automatique tenait sa marche à quelques secondes près. Ce matin, elle a pris trois minutes d'avance. Dans la grande majorité des cas, le coupable est invisible : le magnétisme. Bonne nouvelle, c'est aussi l'une des pannes les plus simples et les moins chères à régler.

## Pourquoi une montre s'aimante

Le cœur d'une montre mécanique est son organe régulateur, le **balancier-spiral**. Le spiral est un ressort extrêmement fin qui se contracte et se détend plusieurs fois par seconde. Sur la plupart des montres, il est fait d'un alliage métallique sensible aux champs magnétiques.

Quand la montre passe près d'un aimant puissant, ce spiral peut s'aimanter à son tour. Ses spires se mettent alors à s'attirer et à coller légèrement entre elles. Le ressort devient en quelque sorte plus court : le balancier oscille plus vite, et la montre **avance**, souvent beaucoup.

Le point important : la montre reste aimantée après l'exposition. S'éloigner de l'aimant ne suffit pas, il faut la démagnétiser.

## Les sources d'aimantation au quotidien

Les aimants sont partout dans un environnement moderne, et souvent cachés :

- **le téléphone et sa coque**, surtout les coques et supports à fixation magnétique ;
- **l'ordinateur portable et la tablette**, dont les capots et les étuis se ferment avec des aimants ;
- **les enceintes, casques et écouteurs**, qui contiennent des aimants puissants ;
- **les fermoirs de sacs et de portefeuilles** aimantés ;
- **les plaques de cuisson à induction** et certains appareils électroménagers.

Le scénario classique : la montre posée la nuit sur la table de chevet, juste à côté du téléphone, ou contre le capot de l'ordinateur pendant une journée de travail.

## Les symptômes d'une montre aimantée

Une montre magnétisée se trahit le plus souvent par un changement brutal :

- elle se met à **avancer fortement**, de plusieurs dizaines de secondes à plusieurs minutes par jour ;
- sa marche devient **irrégulière**, très différente d'un jour à l'autre ;
- plus rarement, elle **retarde** ou s'arrête.

Le signe qui doit vous mettre sur la piste : la dérive apparaît du jour au lendemain, sans choc ni chute. Une dérive lente et progressive, avec une réserve de marche qui baisse, évoque plutôt des huiles fatiguées et une révision qui approche, comme on l'explique dans notre guide sur la [précision d'une montre mécanique](/magazine/precision-montre-mecanique/).

![Gros plan sur le cadran noir d'une Omega Seamaster Professional, aiguilles floues en mouvement](../images/omega-seamaster-professional-cadran-detail.webp "Une montre aimantée s'emballe : elle avance souvent de plusieurs minutes par jour.")

## Comment vérifier si votre montre est magnétisée

**Le test de la boussole.** C'est le plus simple. Posez une boussole classique à plat, attendez que l'aiguille soit stable, puis approchez lentement la montre, côté boîtier, et faites-en le tour. Si l'aiguille de la boussole bouge nettement au passage de la montre, celle-ci est aimantée.

**La mesure de la marche.** Comparez votre montre à une heure de référence pendant deux ou trois jours. Si elle avance soudain de beaucoup plus que d'habitude, le magnétisme est le premier suspect.

**Le timegrapher.** Un chronocomparateur affiche la marche en quelques secondes. Une montre aimantée y montre typiquement une avance très importante, parfois avec un tracé désordonné. Dans Arcora, le **timegrapher** intégré mesure la marche et le défaut de repère avec le micro du téléphone. Faites une mesure avant et après démagnétisation : l'écart parle de lui-même. Notre guide pour [lire une mesure de timegrapher](/magazine/timegrapher-lire-mesure-montre/) détaille la méthode.

## Démagnétiser sa montre : chez l'horloger ou soi-même

**Chez l'horloger.** C'est la solution la plus sûre. L'horloger pose la montre sur un démagnétiseur, l'opération prend quelques secondes et elle est souvent facturée une somme modique, parfois offerte.

**Avec un démagnétiseur domestique.** On trouve de petits démagnétiseurs, souvent des boîtiers bleus avec un bouton, vendus pour l'horlogerie. Le principe général :

1. Posez la montre au centre de l'appareil.
2. Maintenez le bouton enfoncé pour activer le champ.
3. Sans relâcher, éloignez lentement la montre de l'appareil, d'une trentaine de centimètres.
4. Relâchez le bouton seulement une fois la montre éloignée.
5. Vérifiez à la boussole et mesurez la marche. Recommencez si besoin.

L'ordre compte : couper le champ alors que la montre est encore posée dessus peut la laisser aimantée. Suivez toujours la notice de l'appareil, et en cas de doute, ou pour une montre de valeur, préférez l'horloger.

Si la montre reste déréglée après démagnétisation, un passage à l'atelier s'impose.

## Quelles montres résistent au magnétisme ?

| Type de montre | Sensibilité au magnétisme |
| --- | --- |
| Mécanique classique | Sensible : le spiral métallique peut s'aimanter |
| Mécanique « antimagnétique » (norme ISO 764) | Résiste à un champ modéré, celui de la vie courante |
| Mécanique à cage en fer doux | Mieux protégée : la cage fait écran autour du mouvement |
| Mécanique à spiral en silicium | Le spiral, amagnétique, ne s'aimante pas |
| Quartz | Peut s'arrêter ou retarder pendant l'exposition, repart en général ensuite |

La norme **ISO 764** définit ce qu'est une montre antimagnétique : elle doit résister à un champ d'environ 4 800 A/m, soit autour de 60 gauss, en gardant une marche acceptable.

Certaines montres vont beaucoup plus loin. La Rolex Milgauss doit son nom à sa résistance à 1 000 gauss. Les montres Omega certifiées Master Chronometer sont testées à 15 000 gauss. Et de nombreuses marques utilisent aujourd'hui des spiraux en silicium, insensibles au magnétisme.

## Les bons réflexes pour éviter que ça recommence

- Ne posez pas votre montre sur le téléphone, la tablette ou l'ordinateur portable.
- Gardez-la à distance des enceintes et des fermoirs aimantés.
- Sur la table de chevet, laissez quelques dizaines de centimètres entre la montre et le téléphone.
- Si la montre s'emballe, pensez magnétisme avant de vous inquiéter.

## Garder une trace dans Arcora

Une démagnétisation est une petite intervention, mais elle compte dans l'historique d'une montre. Dans l'onglet **Entretien** de la fiche, ajoutez-la comme un **réglage**, avec la date et l'éventuel coût. Enregistrez une mesure de précision avant et après : si la montre se remet à dériver dans quelques mois, vous saurez tout de suite si le problème est revenu.

## En résumé

- Une montre mécanique qui avance soudain de plusieurs minutes par jour est très souvent aimantée.
- Téléphones, ordinateurs, enceintes et fermoirs aimantés sont les sources les plus courantes.
- Une boussole ou une mesure de marche suffit à confirmer le diagnostic.
- La démagnétisation prend quelques secondes chez l'horloger, et se fait aussi avec un appareil domestique.
- Les spiraux en silicium et les montres certifiées résistent bien mieux au magnétisme.

## Questions fréquentes

### Comment savoir si ma montre est magnétisée ?

Le signe le plus courant est une avance soudaine et importante, souvent plusieurs minutes par jour, sans choc préalable. Pour confirmer, approchez la montre d'une boussole posée à plat : si l'aiguille bouge nettement, la montre est aimantée. Une mesure au timegrapher, avant et après démagnétisation, permet aussi de trancher.

### Est-ce que le magnétisme abîme une montre ?

En général, non : l'aimantation dérègle la marche sans casser de pièce. Une fois la montre démagnétisée, elle retrouve le plus souvent sa précision d'origine. Si ce n'est pas le cas, faites-la contrôler par un horloger, car la dérive peut avoir une autre cause, comme un réglage ou une révision nécessaire.

### Une montre à quartz peut-elle être magnétisée ?

Une montre à quartz est beaucoup moins concernée. Un champ magnétique fort peut perturber son petit moteur pas à pas et la faire s'arrêter ou retarder pendant l'exposition, mais elle repart en général normalement une fois éloignée de la source. Le phénomène d'aimantation durable touche surtout les montres mécaniques.
$md$,
'local:longines-grand-seiko-tudor-black-bay-bureau.webp', 'Trois montres posées sur un tapis de découpe quadrillé : un chronographe Longines sur cuir noir, une Grand Seiko sur bracelet en daim beige et une Tudor Black Bay à lunette 24 heures sur acier, à côté d''un clavier d''ordinateur et d''un smartphone', 'Clavier, téléphone, coque aimantée : sur un bureau, les aimants sont partout.', 'published', '2026-12-14')
on conflict (lang, slug) do nothing;

insert into public.magazine_articles (lang, slug, translation_key, title, description, category, author, body_md, cover_path, cover_alt, cover_caption, status, published_at)
values ('en', 'magnetized-watch-how-to-fix', 'magnetized-watch', 'Magnetized watch: symptoms, how to test and demagnetize it', 'Is your mechanical watch suddenly gaining minutes a day? It may be magnetized. How to check, how to demagnetize it, and how to stop it happening again.', 'Care', 'Quentin Mahé',
$md$Yesterday your automatic watch was holding its rate to within a few seconds. This morning it's three minutes fast. In the vast majority of cases the culprit is invisible: magnetism. The good news is that it's also one of the simplest and cheapest problems to fix.

## Why a watch becomes magnetized

The heart of a mechanical watch is its regulating organ, the **balance and hairspring**. The hairspring is an extremely fine spring that coils and uncoils several times a second. In most watches it's made from a metal alloy that reacts to magnetic fields.

When the watch comes close to a strong magnet, the hairspring can become magnetized itself. Its coils then attract each other and stick together slightly. The spring effectively becomes shorter: the balance swings faster and the watch **gains time**, often a lot.

The key point: the watch stays magnetized after the exposure. Moving away from the magnet isn't enough; it needs to be demagnetized.

## Everyday sources of magnetism

Magnets are everywhere in modern life, and often hidden:

- **your phone and its case**, especially cases and mounts with magnetic attachment;
- **laptops and tablets**, whose lids and covers close with magnets;
- **speakers, headphones and earbuds**, which contain strong magnets;
- **magnetic clasps** on bags and wallets;
- **induction hobs** and some household appliances.

The classic scenario: the watch left overnight on the bedside table right next to the phone, or resting against a laptop all working day.

## Symptoms of a magnetized watch

A magnetized watch usually gives itself away through a sudden change:

- it starts **gaining a lot**, from tens of seconds to several minutes a day;
- its rate becomes **erratic**, very different from one day to the next;
- less often, it **loses time** or stops.

The tell-tale sign: the drift appears overnight, with no knock or drop. A slow, gradual drift together with a shrinking power reserve points instead to ageing oils and an upcoming service, as explained in our guide to [mechanical watch accuracy](/en/magazine/mechanical-watch-accuracy/).

![Close-up of the black dial of an Omega Seamaster Professional, hands blurred in motion](../images/omega-seamaster-professional-cadran-detail.webp "A magnetized watch races ahead, often gaining several minutes a day.")

## How to check whether your watch is magnetized

**The compass test.** This is the simplest. Lay an ordinary compass flat, wait for the needle to settle, then slowly bring the watch close, case first, and move it around the compass. If the needle clearly moves as the watch passes, the watch is magnetized.

**Measuring the rate.** Compare your watch with a reference time over two or three days. If it's suddenly gaining far more than usual, magnetism is the first suspect.

**The timegrapher.** A timing machine shows the rate in seconds. A magnetized watch typically shows a very large gain, sometimes with a messy trace. In Arcora, the built-in **timegrapher** measures rate and beat error using your phone's microphone. Take a reading before and after demagnetizing: the difference speaks for itself. Our guide on [how to read a timegrapher](/en/magazine/how-to-read-timegrapher/) explains the method.

## Demagnetizing your watch: watchmaker or DIY

**At a watchmaker.** This is the safest option. The watchmaker places the watch on a demagnetizer, the job takes a few seconds and it's usually inexpensive, sometimes free.

**With a home demagnetizer.** Small demagnetizers sold for watchmaking, often blue boxes with a single button, are easy to find. The general principle:

1. Place the watch in the middle of the device.
2. Press and hold the button to switch on the field.
3. Still holding it, slowly move the watch away from the device, about 30 cm (a foot).
4. Release the button only once the watch is well away.
5. Check with the compass and measure the rate. Repeat if needed.

The order matters: switching the field off while the watch is still on the device can leave it magnetized. Always follow the device's instructions and, if in doubt or for a valuable watch, go to a watchmaker.

If the watch still runs badly after demagnetizing, it needs a workshop visit.

## Which watches resist magnetism?

| Type of watch | Sensitivity to magnetism |
| --- | --- |
| Standard mechanical | Sensitive: the metal hairspring can become magnetized |
| "Anti-magnetic" mechanical (ISO 764) | Withstands a moderate, everyday field |
| Mechanical with a soft-iron inner case | Better protected: the cage shields the movement |
| Mechanical with a silicon hairspring | The hairspring is non-magnetic and can't be magnetized |
| Quartz | May stop or lose time during exposure, usually restarts afterwards |

The **ISO 764** standard defines an anti-magnetic watch: it must withstand a field of about 4,800 A/m, roughly 60 gauss, while keeping an acceptable rate.

Some watches go much further. The Rolex Milgauss takes its name from its resistance to 1,000 gauss. Omega watches certified as Master Chronometers are tested at 15,000 gauss. And many brands now use silicon hairsprings, which are unaffected by magnetism.

## Good habits to stop it happening again

- Don't rest your watch on your phone, tablet or laptop.
- Keep it away from speakers and magnetic clasps.
- On the bedside table, leave a gap of a foot or so between watch and phone.
- If the watch starts racing, think magnetism before you worry.

## Keeping a record in Arcora

Demagnetizing is a small job, but it belongs in a watch's history. In the **Service** tab of the watch's page, log it as a **regulation**, with the date and any cost. Save an accuracy reading before and after: if the watch starts drifting again in a few months, you'll know straight away whether the problem is back.

## In short

- A mechanical watch that suddenly gains several minutes a day is very often magnetized.
- Phones, laptops, speakers and magnetic clasps are the most common sources.
- A compass or a rate measurement is enough to confirm it.
- Demagnetizing takes seconds at a watchmaker, and can also be done with a home device.
- Silicon hairsprings and certified watches resist magnetism far better.

## Frequently asked questions

### How do I know if my watch is magnetized?

The most common sign is a sudden, large gain, often several minutes a day, with no knock beforehand. To confirm, bring the watch close to a compass lying flat: if the needle clearly moves, the watch is magnetized. A timegrapher reading taken before and after demagnetizing will also settle the question quickly.

### Does magnetism damage a watch?

Usually not: magnetism upsets the rate without breaking anything. Once the watch has been demagnetized, it generally gets its original accuracy back. If it doesn't, have a watchmaker check it, because the drift may have another cause, such as the watch needing regulation or a full service.

### Can a quartz watch become magnetized?

A quartz watch is far less affected. A strong magnetic field can disturb its small stepper motor and make it stop or lose time during the exposure, but it usually restarts normally once it's away from the source. Lasting magnetization is mainly a problem for mechanical watches, not quartz ones.
$md$,
'local:longines-grand-seiko-tudor-black-bay-bureau.webp', 'Three watches on a gridded cutting mat: a Longines chronograph on black leather, a Grand Seiko on a beige suede strap and a Tudor Black Bay with a 24-hour bezel on a steel bracelet, next to a computer keyboard and a smartphone', 'Keyboard, phone, magnetic case: on a desk, magnets are everywhere.', 'published', '2026-12-14')
on conflict (lang, slug) do nothing;
