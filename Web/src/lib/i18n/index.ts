export * from './types';
export * from './useLanguage';
export * from './utils';
export * from './useLanguageValidation';

// Importar configuración de idiomas
import { languages } from './languages';

// Importar todas las traducciones disponibles
import { en } from './translations/en';
import { es } from './translations/es';

// Exportar el objeto de traducciones
export const translations = {
  en,
  es,
  // TODO: Agregar otros idiomas cuando estén listos
  // zh: await import('./translations/zh').then(m => m.zh),
  // hi: await import('./translations/hi').then(m => m.hi),
  // ar: await import('./translations/ar').then(m => m.ar),
  // pt: await import('./translations/pt').then(m => m.pt),
  // bn: await import('./translations/bn').then(m => m.bn),
  // ru: await import('./translations/ru').then(m => m.ru),
  // ja: await import('./translations/ja').then(m => m.ja),
  // de: await import('./translations/de').then(m => m.de),
};

// Filtrar idiomas disponibles automáticamente
// Solo incluir idiomas que tengan archivos de traducción completos
export const availableLanguages = Object.fromEntries(
  Object.entries(languages).filter(([code]) => code in translations)
);

// Exportar solo los idiomas disponibles
export { availableLanguages as languages };
