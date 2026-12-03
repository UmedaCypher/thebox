import { describe, expect, it } from 'vitest';
import { analyze, synthesize } from '../timegrapher';

// Le signal de test reproduit une montre à cadence, marche et défaut de repère connus :
// l'analyse doit les retrouver, à la précision qu'un timegrapher au micro peut tenir.
describe('timegrapher', () => {
  const rate = 44100;

  it.each([
    [21600, 5, 0.4],
    [28800, -3, 0.2],
    [25200, 12, 0.8],
  ])('retrouve %i alt/h, %i s/j et %f ms', (bph, secondsPerDay, beatError) => {
    const signal = synthesize(rate, 12, bph, secondsPerDay, beatError);
    const result = analyze(signal, rate);
    expect(result).not.toBeNull();
    expect(result!.bph).toBe(bph);
    expect(Math.abs(result!.rate - secondsPerDay)).toBeLessThan(3);
    expect(Math.abs(result!.beatError - beatError)).toBeLessThan(0.3);
  });

  it('ne donne pas de mesure sur du silence', () => {
    expect(analyze(new Float32Array(rate * 6), rate)).toBeNull();
  });
});
