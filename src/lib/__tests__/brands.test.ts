import { describe, expect, it, vi } from 'vitest';

// Le client Supabase n'est pas utile à ces fonctions pures
vi.mock('../supabaseClient', () => ({ supabase: {} }));
const { closeBrand, normalizeBrand, normalizeModel, officialBrand } = await import('../brands');

const BRANDS = ['Rolex', 'Omega', 'Jaeger-LeCoultre', 'A. Lange & Söhne', 'Grand Seiko', 'Tudor'];

describe('marques et modèles', () => {
  it('reprend l’écriture officielle à la casse, aux accents et à la ponctuation près', () => {
    expect(officialBrand('rolex', BRANDS)).toBe('Rolex');
    expect(officialBrand('jaeger lecoultre', BRANDS)).toBe('Jaeger-LeCoultre');
    expect(officialBrand('a lange & sohne', BRANDS)).toBe('A. Lange & Söhne');
    expect(officialBrand('Rollex', BRANDS)).toBeNull();
  });

  it('suggère une marque proche sans jamais corriger d’office', () => {
    expect(closeBrand('Rollex', BRANDS)).toBe('Rolex');
    expect(closeBrand('Omegaa', BRANDS)).toBe('Omega');
    expect(closeBrand('Rolex', BRANDS)).toBeNull();
    expect(closeBrand('Zz', BRANDS)).toBeNull();
    expect(closeBrand('Panerai', BRANDS)).toBeNull();
  });

  it('met au propre une marque inconnue saisie en minuscules', () => {
    expect(normalizeBrand('grand seiko', BRANDS)).toBe('Grand Seiko');
    expect(normalizeBrand('san martin', BRANDS)).toBe('San Martin');
    expect(normalizeBrand('MkII', BRANDS)).toBe('MkII');
  });

  it('reprend l’écriture courante d’un modèle', () => {
    expect(normalizeModel('submariner date', ['Submariner Date', 'GMT-Master II'])).toBe('Submariner Date');
    expect(normalizeModel('Explorer', ['Submariner Date'])).toBe('Explorer');
  });
});
