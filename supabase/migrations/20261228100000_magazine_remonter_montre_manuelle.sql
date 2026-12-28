-- =============================================================================
-- Magazine : « Remonter une montre manuelle : combien de tours et quand ? » (FR + EN), publié.
-- Se relance sans risque : un article déjà présent (même langue, même adresse) n'est pas modifié.
-- =============================================================================

insert into public.magazine_articles (lang, slug, translation_key, title, description, category, author, body_md, cover_path, cover_alt, cover_caption, status, published_at)
values ('fr', 'remonter-montre-manuelle', 'wind-manual-watch', 'Remonter une montre manuelle : combien de tours et quand ?', 'Sens de rotation, nombre de tours, moment idéal, risque de trop remonter : la méthode simple pour remonter une montre mécanique sans l''abîmer.', 'Entretien', 'Quentin Mahé',
$md$Une montre à remontage manuel ne demande qu'une chose : que vous tourniez sa couronne. Pas de pile, pas de masse oscillante, juste un ressort que vous armez vous-même. Ce petit rituel quotidien fait partie du plaisir, mais il soulève toujours les mêmes questions : dans quel sens tourner, combien de tours donner, à quel moment, et peut-on trop remonter ? Voici la méthode, simple et sans risque pour le mouvement.

## Comment fonctionne le remontage manuel

Dans une montre mécanique, l'énergie est stockée dans le **ressort de barillet**, une longue lame d'acier enroulée dans un petit tambour. En tournant la couronne, vous enroulez ce ressort. En se détendant lentement, il entraîne les rouages, l'échappement et le balancier, qui découpent le temps en battements réguliers.

Sur une montre **automatique**, une masse oscillante fait ce travail à votre place quand vous bougez le poignet. Sur une montre **manuelle**, il n'y a pas de masse : si vous ne la remontez pas, elle s'arrête dès que la réserve de marche est épuisée, souvent autour de 40 heures sur les calibres classiques, parfois bien davantage sur les mouvements récents.

![Fond transparent d'une montre Tissot laissant voir le mouvement automatique et sa masse oscillante, sur un bracelet cuir noir posé sur une pochette en cuir](../images/tissot-fond-transparent-mouvement-automatique.webp "Sur une automatique, la masse oscillante remonte le ressort ; sur une manuelle, c'est votre couronne.")

## La méthode pas à pas

1. **Retirez la montre du poignet.** Remonter une montre portée exerce une force en biais sur la tige de remontoir. Tenue à plat entre vos doigts, elle ne subit aucune contrainte.
2. **Dévissez la couronne si elle est vissée.** Sur les montres de plongée et beaucoup de sportives, la couronne se visse sur le boîtier pour l'étanchéité. Tournez-la vers vous jusqu'à ce qu'elle se libère. Elle se trouve alors en position de remontage.
3. **Tournez dans le bon sens.** Sur la grande majorité des montres, c'est le sens horaire qui arme le ressort : cadran face à vous, couronne à droite, vous la faites tourner vers le haut, de 6 h vers 12 h. Dans l'autre sens, elle tourne à vide.
4. **Allez jusqu'à sentir une résistance.** Le nombre de tours varie selon le calibre, souvent quelques dizaines à partir d'une montre arrêtée. Quand la couronne devient ferme, arrêtez-vous. Ne forcez jamais au-delà.
5. **Revissez la couronne** en la poussant doucement contre le boîtier, puis en la tournant dans le sens horaire jusqu'au contact, sans serrer fort.

Faites des gestes courts et réguliers avec le pouce et l'index plutôt que de grands mouvements nerveux. La couronne et la tige sont des pièces fines : la douceur les préserve.

## Peut-on trop remonter une montre ?

C'est la crainte la plus répandue, et elle est en grande partie infondée. Sur une montre manuelle en bon état, le ressort arrive simplement en butée : vous sentez la couronne se bloquer, et c'est le signal d'arrêter. Le vrai risque n'est pas de « trop remonter », c'est de **forcer une fois la butée atteinte**, ce qui peut abîmer le ressort ou la tige.

Les montres automatiques, elles, ont un ressort monté avec une bride glissante : une fois armé, il patine dans son barillet. Vous pouvez donc les remonter à la main sans craindre la butée.

Si une montre manuelle se bloque après très peu de tours alors qu'elle était arrêtée, ou si elle s'arrête bien avant sa réserve habituelle, faites-la voir par un horloger : le ressort ou la lubrification peuvent être en cause.

## Quand la remonter

Le meilleur moment est **le matin, chaque jour, à la même heure**. Trois raisons à cela :

- **La régularité.** Un ressort bien armé délivre une force plus constante. Remonter chaque jour évite de faire tourner la montre en fin de réserve, là où la marche est souvent moins stable.
- **L'habitude.** Lier le remontage au moment où vous mettez la montre évite de la retrouver arrêtée.
- **La journée devant elle.** Armée le matin, la montre a toute sa réserve pendant que vous la portez.

Si la montre est complètement arrêtée, remontez-la jusqu'à la butée, puis mettez-la à l'heure. Pensez à éviter de régler la date entre 21 h et 3 h environ si elle en a une : c'est la plage où beaucoup de mécanismes changent de date, et une manipulation à ce moment peut les fatiguer.

## Et les montres automatiques ?

La plupart des montres automatiques se remontent aussi à la main, mais pas toutes : certains calibres d'entrée de gamme, comme le Seiko 7S26, ne le permettent pas. Le remontage manuel est utile pour relancer une automatique arrêtée avant de la porter. Une vingtaine à une quarantaine de tours donnent une base de départ correcte ; le poignet fait ensuite le reste. Si votre automatique s'arrête souvent malgré tout, notre article sur [la montre automatique qui s'arrête](/magazine/montre-automatique-qui-s-arrete/) passe en revue les causes possibles.

## Les erreurs à éviter

| Erreur | Pourquoi l'éviter |
|---|---|
| Remonter la montre au poignet | Force latérale sur la tige de remontoir |
| Forcer après la butée | Risque pour le ressort et la tige |
| Oublier de revisser la couronne | L'étanchéité n'est plus assurée |
| Tirer la couronne d'un coup sec | La tige peut se désengager ou se tordre |
| Tourner la couronne en position tirée | Vous déplacez les aiguilles au lieu d'armer le ressort |

## Suivre sa montre dans Arcora

Dans Arcora, la fiche de chaque montre indique son type de mouvement : choisissez **Manuel** pour vos montres à remontage manuel. Vous pouvez aussi noter la **précision** de la montre au fil du temps, ou la mesurer avec le [timegrapher en ligne](/outils/timegrapher/) : une marche qui se dégrade, alors que vous la remontez chaque matin, est un bon indicateur qu'une révision approche. Pour savoir quels écarts sont normaux, voyez notre guide sur [la précision d'une montre mécanique](/magazine/precision-montre-mecanique/).

## En résumé

- Retirez la montre du poignet et dévissez la couronne si elle est vissée.
- Tournez dans le sens horaire jusqu'à sentir une résistance, sans jamais forcer.
- Remontez chaque matin, à la même heure, pour une marche plus régulière.
- Une manuelle saine ne se « surremonte » pas : le danger, c'est de forcer en butée.
- Revissez toujours la couronne pour préserver l'étanchéité.

## Questions fréquentes

### Combien de tours faut-il pour remonter une montre manuelle ?

Cela dépend du calibre et de l'état de charge. À partir d'une montre arrêtée, comptez souvent quelques dizaines de tours de couronne. Le repère le plus fiable reste la résistance : quand la couronne devient ferme et ne tourne plus librement, le ressort est armé. Arrêtez-vous à ce moment, sans forcer davantage.

### Peut-on casser une montre en la remontant trop ?

Une montre manuelle en bon état ne se casse pas parce qu'on la remonte complètement : le ressort arrive en butée et la couronne se bloque. Le risque vient d'une force excessive appliquée après ce point. Sur une automatique, une bride glissante laisse patiner le ressort, ce qui rend la butée sans danger.

### Faut-il remonter une montre manuelle tous les jours ?

C'est l'idéal si vous la portez. La réserve de marche dépasse rarement deux jours sur les calibres classiques, et un ressort bien armé délivre une force plus régulière. Si elle reste au repos plusieurs jours, la laisser s'arrêter ne l'abîme pas : il suffira de la remonter et de la remettre à l'heure avant de la porter.
$md$,
'local:tissot-tradition-chronographe-or-rose.webp', 'Chronographe Tissot à cadran blanc, boîtier doré rose et bracelet cuir brun, couronne et poussoirs éclairés par le soleil devant un rideau bleu', 'Tout passe par la couronne : quelques tours chaque matin suffisent.', 'published', '2026-12-28')
on conflict (lang, slug) do nothing;

insert into public.magazine_articles (lang, slug, translation_key, title, description, category, author, body_md, cover_path, cover_alt, cover_caption, status, published_at)
values ('en', 'how-to-wind-a-watch', 'wind-manual-watch', 'How to wind a manual watch: how many turns, and when?', 'Which direction to turn, how many turns, the best time of day and whether you can overwind: the simple way to wind a mechanical watch safely.', 'Care', 'Quentin Mahé',
$md$A hand-wound watch asks for just one thing: that you turn its crown. No battery, no rotor, only a spring that you wind yourself. That small daily ritual is part of the pleasure, but it always raises the same questions: which way to turn, how many turns, when to do it, and can you overwind it? Here is the method, simple and safe for the movement.

## How manual winding works

In a mechanical watch, energy is stored in the **mainspring**, a long steel strip coiled inside a small drum called the barrel. Turning the crown tightens that spring. As it slowly unwinds, it drives the gear train, the escapement and the balance wheel, which slice time into regular beats.

On an **automatic** watch, a rotor does that job for you as your wrist moves. A **manual** watch has no rotor: if you don't wind it, it stops as soon as the power reserve runs out, often around 40 hours on classic calibres and sometimes much longer on recent movements.

![Transparent caseback of a Tissot watch showing the automatic movement and its rotor, on a black leather strap resting on a leather pouch](../images/tissot-fond-transparent-mouvement-automatique.webp "On an automatic, the rotor winds the mainspring; on a manual watch, your crown does.")

## Step by step

1. **Take the watch off your wrist.** Winding a watch while wearing it puts sideways pressure on the winding stem. Held flat between your fingers, it is under no strain.
2. **Unscrew the crown if it screws down.** On dive watches and many sports models, the crown screws onto the case for water resistance. Turn it towards you until it pops free. It is then in the winding position.
3. **Turn it the right way.** On the vast majority of watches, clockwise winds the mainspring: dial facing you, crown on the right, you roll it upwards, from 6 o'clock towards 12. The other way it simply freewheels.
4. **Stop when you feel resistance.** The number of turns depends on the calibre, often a few dozen from a stopped watch. When the crown becomes firm, stop. Never force it beyond that point.
5. **Screw the crown back down** by pressing it gently against the case, then turning it clockwise until it seats, without overtightening.

Use short, even movements between thumb and forefinger rather than big, jerky twists. The crown and stem are delicate parts, and a gentle touch keeps them healthy.

## Can you overwind a watch?

It is the most common worry, and it is largely unfounded. On a manual watch in good condition, the mainspring simply reaches its stop: you feel the crown lock, and that is your cue to stop. The real risk is not "overwinding", it is **forcing the crown once it has reached the stop**, which can damage the spring or the stem.

Automatic watches have a mainspring fitted with a slipping bridle: once fully wound, it slips inside the barrel. You can therefore wind them by hand without worrying about a hard stop.

If a manual watch locks up after very few turns from a stopped state, or stops well before its usual reserve, have a watchmaker look at it: the mainspring or the lubrication may be the cause.

## When to wind it

The best time is **in the morning, every day, at the same time**. There are three reasons:

- **Consistency.** A well-wound spring delivers more even force. Winding daily keeps the watch from running at the end of its reserve, where timekeeping is often less stable.
- **Habit.** Tying winding to the moment you put the watch on means you won't find it stopped.
- **A full day ahead.** Wound in the morning, the watch has its whole reserve while you wear it.

If the watch has stopped completely, wind it to the stop, then set the time. If it has a date, avoid changing it between roughly 9 pm and 3 am: that is when many mechanisms are switching the date, and adjusting it then can strain them.

## What about automatic watches?

Most automatic watches can also be wound by hand, but not all: some entry-level calibres, such as the Seiko 7S26, cannot. Manual winding is handy for restarting a stopped automatic before you put it on. Twenty to forty turns give it a decent starting charge; your wrist does the rest. If your automatic keeps stopping anyway, our article on [why an automatic watch stops](/en/magazine/automatic-watch-stops/) goes through the likely causes.

## Mistakes to avoid

| Mistake | Why to avoid it |
|---|---|
| Winding the watch on your wrist | Sideways pressure on the winding stem |
| Forcing past the stop | Risk to the mainspring and stem |
| Forgetting to screw the crown back down | Water resistance is no longer guaranteed |
| Yanking the crown out | The stem can disengage or bend |
| Turning the crown while pulled out | You move the hands instead of winding the spring |

## Tracking your watch in Arcora

In Arcora, each watch's page records its movement type: choose **Manual wind** for your hand-wound pieces. You can also log the watch's **accuracy** over time, or measure it with the [online timegrapher](/en/tools/timegrapher/): timekeeping that keeps getting worse even though you wind it every morning is a good sign a service is coming up. To know which deviations are normal, see our guide to [mechanical watch accuracy](/en/magazine/mechanical-watch-accuracy/).

## In short

- Take the watch off your wrist and unscrew the crown if it screws down.
- Turn clockwise until you feel resistance, and never force it.
- Wind every morning at the same time for steadier timekeeping.
- A healthy manual watch can't really be "overwound": the danger is forcing it at the stop.
- Always screw the crown back down to keep it water-resistant.

## Frequently asked questions

### How many turns does it take to wind a manual watch?

It depends on the calibre and how much charge is left. From a stopped watch, it often takes a few dozen turns of the crown. The most reliable sign is resistance: when the crown becomes firm and no longer turns freely, the mainspring is fully wound. Stop at that point and don't push any further.

### Can you break a watch by winding it too much?

A manual watch in good condition will not break because you wind it fully: the mainspring reaches its stop and the crown locks. The risk comes from applying excessive force after that point. On an automatic, a slipping bridle lets the mainspring slip, so reaching full wind is harmless.

### Do you need to wind a manual watch every day?

It is ideal if you are wearing it. On classic calibres the power reserve rarely exceeds two days, and a well-wound mainspring delivers steadier force. If the watch sits unworn for several days, letting it stop does it no harm: simply wind it and set the time again before you put it on.
$md$,
'local:tissot-tradition-chronographe-or-rose.webp', 'Tissot chronograph with a white dial, rose-gold-tone case and brown leather strap, its crown and pushers lit by the sun against a blue curtain', 'It all happens at the crown: a few turns each morning is enough.', 'published', '2026-12-28')
on conflict (lang, slug) do nothing;
