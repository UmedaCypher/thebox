import { useCallback, useEffect, useRef, useState } from 'react';
import type { DependencyList } from 'react';

/** Charge des données asynchrones avec états de chargement et d'erreur, et une fonction pour recharger. */
export function useLoad<T>(loader: () => Promise<T>, deps: DependencyList, enabled = true) {
  const [data, setData] = useState<T | null>(null);
  const [loading, setLoading] = useState(enabled);
  const [error, setError] = useState<string | null>(null);

  // eslint-disable-next-line react-hooks/exhaustive-deps
  const run = useCallback(loader, deps);

  // Seule la réponse du dernier chargement compte : si les filtres changent pendant qu'une requête
  // est en cours, sa réponse arrivée en retard n'écrase pas celle de la plus récente.
  const latest = useRef(0);

  const reload = useCallback(async () => {
    const id = ++latest.current;
    setLoading(true);
    setError(null);
    try {
      const value = await run();
      if (id === latest.current) setData(value);
    } catch (e) {
      if (id === latest.current) setError(e instanceof Error ? e.message : 'Une erreur est survenue.');
    } finally {
      if (id === latest.current) setLoading(false);
    }
  }, [run]);

  useEffect(() => {
    if (enabled) reload();
  }, [enabled, reload]);

  return { data, setData, loading, error, reload };
}
