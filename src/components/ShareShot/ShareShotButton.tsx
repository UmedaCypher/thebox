import { useState } from 'react';
import { Share2 } from 'lucide-react';
import { useAuth } from '../../contexts/AuthContext';
import { trackEvent } from '../../lib/api';
import { drawShotCard, shareImage, type ShotCardInput } from '../../lib/shareCard';
import { withRef } from '../../lib/source';
import { defineStrings, useStrings } from '../../i18n';

const S = defineStrings({
  share: 'Partager la photo',
  preparing: 'Préparation…',
  failed: 'Partage impossible.',
  text: (watch: string, link: string) => `${watch ? `${watch} au poignet` : 'Au poignet'}, sur Arcora ${link}`,
}, {
  share: 'Share the photo',
  preparing: 'Preparing…',
  failed: "Couldn't share.",
  text: (watch: string, link: string) => `${watch ? `${watch} on the wrist` : 'On the wrist'}, on Arcora ${link}`,
});

/**
 * Partage une photo (wrist shot, post) mise en page dans un cadre Arcora : image prête pour un forum,
 * un groupe Facebook ou une story, avec le lien de l'app (et le code de parrainage du membre connecté).
 */
export default function ShareShotButton({ shot, className, iconOnly = false, onError }: {
  shot: ShotCardInput; className?: string; iconOnly?: boolean; onError?: (message: string) => void;
}) {
  const t = useStrings(S);
  const { profile } = useAuth();
  const [busy, setBusy] = useState(false);

  const share = async () => {
    setBusy(true);
    try {
      const blob = await drawShotCard(shot);
      const watch = [shot.brand, shot.model].filter(Boolean).join(' ');
      const link = withRef(`${window.location.origin}/galerie`, profile?.username);
      const name = `arcora-${watch || 'wrist-shot'}`.toLowerCase().normalize('NFD').replace(/[^a-z0-9]+/g, '-').replace(/-+$/, '');
      trackEvent('link_shared');
      await shareImage(blob, `${name}.png`, t.text(watch, link));
    } catch (e) {
      onError?.(e instanceof Error ? e.message : t.failed);
    }
    setBusy(false);
  };

  return (
    <button type="button" className={className} onClick={share} disabled={busy} aria-busy={busy}
      aria-label={iconOnly ? t.share : undefined} title={iconOnly ? t.share : undefined}>
      <Share2 size={iconOnly ? 18 : 16} aria-hidden="true" />
      {!iconOnly && <span>{busy ? t.preparing : t.share}</span>}
    </button>
  );
}
