import { useEffect, useState } from 'react';
import { createPortal } from 'react-dom';
import { Download, Share2 } from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { trackEvent } from '../../lib/api';
import { downloadImage, drawShotCard, shareImage, SHOT_TONES, type ShotCardInput, type ShotTone } from '../../lib/shareCard';
import { withRef } from '../../lib/source';
import { Button, Notice, Segmented, Sheet } from '../ui';
import { defineStrings, useStrings } from '../../i18n';
import s from './ShareShot.module.css';

const S = defineStrings({
  share: 'Partager la photo',
  title: 'Partager la photo',
  tone: 'Lumière',
  tones: { laiton: 'Laiton', ruby: 'Rubis', lume: 'Lume' } as Record<ShotTone, string>,
  preview: 'Aperçu de l’image partagée',
  send: 'Partager',
  download: 'Télécharger',
  downloaded: 'Image enregistrée dans vos téléchargements.',
  preparing: 'Préparation…',
  failed: 'Partage impossible.',
  text: (watch: string, link: string) => `${watch ? `${watch} au poignet` : 'Au poignet'}, sur Arcora ${link}`,
}, {
  share: 'Share the photo',
  title: 'Share the photo',
  tone: 'Light',
  tones: { laiton: 'Brass', ruby: 'Ruby', lume: 'Lume' } as Record<ShotTone, string>,
  preview: 'Preview of the shared image',
  send: 'Share',
  download: 'Download',
  downloaded: 'Image saved to your downloads.',
  preparing: 'Preparing…',
  failed: "Couldn't share.",
  text: (watch: string, link: string) => `${watch ? `${watch} on the wrist` : 'On the wrist'}, on Arcora ${link}`,
});

const TONE_KEY = 'arcora-shot-tone';
const storedTone = (): ShotTone => {
  try { const v = localStorage.getItem(TONE_KEY); return SHOT_TONES.includes(v as ShotTone) ? (v as ShotTone) : 'laiton'; } catch { return 'laiton'; }
};

/**
 * Partage une photo (wrist shot, post) mise en page aux couleurs d'Arcora : un aperçu, le choix de la lumière
 * (laiton, rubis, lume), puis le partage natif sur téléphone ou le téléchargement sur ordinateur.
 * Le texte d'accompagnement porte le lien de la Galerie, avec le code de parrainage du membre connecté.
 */
export default function ShareShotButton({ shot, className, iconOnly = false }: {
  shot: ShotCardInput; className?: string; iconOnly?: boolean;
}) {
  const t = useStrings(S);
  const { profile } = useAuth();
  const [open, setOpen] = useState(false);
  const [tone, setTone] = useState<ShotTone>(storedTone);
  const [blob, setBlob] = useState<Blob | null>(null);
  const [url, setUrl] = useState<string | null>(null);
  const [error, setError] = useState<string | null>(null);
  const [busy, setBusy] = useState(false);
  const [saved, setSaved] = useState(false);

  // L'image est refaite à chaque changement de lumière, tant que l'aperçu est ouvert
  useEffect(() => {
    if (!open) return;
    let live = true;
    setBlob(null); setError(null); setSaved(false);
    drawShotCard(shot, tone).then(b => { if (live) setBlob(b); }, e => { if (live) setError(e instanceof Error ? e.message : t.failed); });
    return () => { live = false; };
  }, [open, tone, shot.photo]); // eslint-disable-line react-hooks/exhaustive-deps
  useEffect(() => {
    if (!blob) { setUrl(null); return; }
    const u = URL.createObjectURL(blob); setUrl(u);
    return () => URL.revokeObjectURL(u);
  }, [blob]);

  const pick = (v: ShotTone) => {
    setTone(v);
    try { localStorage.setItem(TONE_KEY, v); } catch { /* préférence non retenue */ }
  };
  const watch = [shot.brand, shot.model].filter(Boolean).join(' ');
  const fileName = `${`arcora-${watch || 'wrist-shot'}`.toLowerCase().normalize('NFD').replace(/[^a-z0-9]+/g, '-').replace(/-+$/, '')}.png`;
  // Pour un forum, un groupe Facebook ou Reddit : l'image seule, à joindre à la main
  const download = () => {
    if (!blob) return;
    trackEvent('link_shared');
    downloadImage(blob, fileName);
    setSaved(true);
  };
  const send = async () => {
    if (!blob) return;
    setBusy(true);
    try {
      const link = withRef(`${window.location.origin}/galerie`, profile?.username);
      trackEvent('link_shared');
      await shareImage(blob, fileName, t.text(watch, link));
    } catch (e) {
      setError(e instanceof Error ? e.message : t.failed);
    }
    setBusy(false);
  };

  return (
    <>
      <button type="button" className={className} onClick={() => setOpen(true)}
        aria-label={iconOnly ? t.share : undefined} title={iconOnly ? t.share : undefined}>
        <Share2 size={iconOnly ? 18 : 16} aria-hidden="true" />
        {!iconOnly && <span>{t.share}</span>}
      </button>
      {open && createPortal(
        // Au-dessus de la vue en grand de la Galerie
        <div className={s.layer} onClick={e => e.stopPropagation()}>
          <Sheet open onClose={() => setOpen(false)} title={t.title}>
            <div className={s.body}>
              <div className={s.preview}>
                {url ? <img src={url} alt={t.preview} /> : <span className={s.loading} aria-live="polite">{t.preparing}</span>}
              </div>
              <Segmented label={t.tone} value={tone} onChange={pick}
                options={SHOT_TONES.map(v => ({ value: v, label: t.tones[v] }))} />
              {error && <Notice tone="error">{error}</Notice>}
              {saved && <Notice tone="ok">{t.downloaded}</Notice>}
              <div className={s.actions}>
                <Button variant="secondary" onClick={download} disabled={!blob}>
                  <Download size={16} aria-hidden="true" />{t.download}
                </Button>
                <Button onClick={send} disabled={!blob || busy}>
                  <Share2 size={16} aria-hidden="true" />{busy ? t.preparing : t.send}
                </Button>
              </div>
            </div>
          </Sheet>
        </div>,
        document.body,
      )}
    </>
  );
}
