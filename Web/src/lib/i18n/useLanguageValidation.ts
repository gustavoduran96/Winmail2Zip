import { useEffect } from 'react';
import { validateLanguageConsistency, logLanguageStatus } from './utils';
import { translations } from './index';

/**
 * Hook para validar automáticamente la consistencia de idiomas
 * Solo se ejecuta en modo desarrollo
 */
export const useLanguageValidation = () => {
  useEffect(() => {
    // Solo validar en desarrollo
    if (process.env.NODE_ENV === 'development') {
      const validation = validateLanguageConsistency(translations);
      
      if (!validation.isValid) {
        console.warn('🌐 Language System Warning:');
        console.warn('Some languages are configured but missing translations:');
        
        if (validation.missingTranslations.length > 0) {
          console.warn('Missing translations:', validation.missingTranslations);
          console.warn('These languages will NOT appear in the selector');
        }
        
        if (validation.extraLanguages.length > 0) {
          console.warn('Extra languages:', validation.extraLanguages);
          console.warn('These languages have translations but no configuration');
        }
        
        console.warn('To fix: Ensure all configured languages have complete translation files');
      } else {
        console.log('🌐 Language System: All languages are properly synchronized');
      }
      
      // Mostrar estado detallado en consola
      logLanguageStatus(translations);
    }
  }, []);
  
  return {
    validate: () => validateLanguageConsistency(translations),
    logStatus: () => logLanguageStatus(translations)
  };
};
