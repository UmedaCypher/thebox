import { Link } from 'react-router-dom';
import { ChevronRight } from 'lucide-react';
import { useLoad } from '../../hooks/useLoad';
import { latestNews } from './latestNews';
import { formatDate } from '../../lib/format';
import { defineStrings, useStrings } from '../../i18n';
import s from './NewsTeaser.module.css';

const S = defineStrings(
  { title: 'À lire', all: 'Toutes les actualités' },
  { title: 'Worth reading', all: 'All news' },
);

export default function NewsTeaser() {
  const t = useStrings(S);
  const q = useLoad(() => latestNews(3), []);
  if (q.loading || !q.data?.length) return null;

  return (
    <section className={s.block} aria-labelledby="news-teaser-title">
      <div className={s.head}>
        <h2 id="news-teaser-title" className={s.title}>{t.title}</h2>
        <Link to="/actualites" className={s.all}>{t.all}<ChevronRight size={16} strokeWidth={1.8} aria-hidden="true" /></Link>
      </div>
      <ul className={s.list}>
        {q.data.map(n => (
          <li key={n.link}>
            <a href={n.link} target="_blank" rel="noopener noreferrer" className={s.item}>
              {n.imageUrl
                ? <img src={n.imageUrl} alt="" loading="lazy" onError={e => (e.currentTarget.style.visibility = 'hidden')} />
                : <span className={s.noImage} aria-hidden="true" />}
              <span className={s.text}>
                <span className={s.itemTitle}>{n.title}</span>
                <span className={s.meta}>{n.source} · {formatDate(n.isoDate ?? n.pubDate, { day: 'numeric', month: 'short' })}</span>
              </span>
            </a>
          </li>
        ))}
      </ul>
    </section>
  );
}
