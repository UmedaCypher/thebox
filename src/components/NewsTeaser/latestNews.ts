import { fetchNews } from '../../lib/api';
import type { NewsItem } from '../../lib/api';
import { NEWS_FEEDS } from '../../lib/news';

/** Les trois derniers articles des sites horlogers, les plus récents d'abord. Rien ne s'affiche si les flux sont indisponibles. */
export async function latestNews(n: number): Promise<(NewsItem & { source: string })[]> {
  // Deux sources en parallèle : si l'une ne répond pas, l'autre suffit.
  const results = await Promise.allSettled(NEWS_FEEDS.slice(0, 2).map(f => fetchNews(f.value).then(items => items.map(i => ({ ...i, source: f.label })))));
  const items = results.flatMap(r => (r.status === 'fulfilled' ? r.value : []));
  const time = (i: NewsItem) => new Date(i.isoDate ?? i.pubDate ?? 0).getTime() || 0;
  const seen = new Set<string>();
  return items
    .filter(i => i.title && i.link && !seen.has(i.title.trim().toLowerCase()) && seen.add(i.title.trim().toLowerCase()))
    .sort((a, b) => time(b) - time(a))
    .slice(0, n);
}
