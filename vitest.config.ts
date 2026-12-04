import { defineConfig } from 'vitest/config';

// Tests unitaires de l'app uniquement : les dossiers posés à côté (clones de skills, magazine) sont ignorés
export default defineConfig({
  test: {
    include: ['src/**/*.test.{ts,tsx}'],
  },
});
