import { useEffect, useState } from 'react';
import { getFoundersOffer } from '../../lib/api';
import type { FoundersOffer as Offer } from '../../lib/api';
import { canPurchase } from '../../lib/features';
import { formatEuros } from '../../lib/format';

/** 1 € plutôt que 1,00 € ; 9,99 € garde ses centimes */
export const eur = (n: number) => formatEuros(n, !Number.isInteger(n));

/** L'offre fondateurs est-elle disponible pour ce visiteur ? (chargée une fois, partagée) */
let cache: Promise<Offer | null> | null = null;
export function useFoundersOffer() {
  const [offer, setOffer] = useState<Offer | null>(null);
  useEffect(() => {
    if (!canPurchase()) return;
    cache ??= getFoundersOffer();
    let alive = true;
    cache.then(o => { if (alive) setOffer(o); });
    return () => { alive = false; };
  }, []);
  return offer && offer.open && !offer.claimed ? offer : null;
}
