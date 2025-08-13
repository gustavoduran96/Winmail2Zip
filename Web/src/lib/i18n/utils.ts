import { Language, LanguageInfo } from './types';
import { languages } from './languages';

/**
 * Verifica si un idioma está disponible (tiene traducciones completas)
 * Esta función se debe llamar después de que translations esté disponible
 */
export const isLanguageAvailable = (translations: Record<string, any>, lang: Language): boolean => {
  return lang in translations;
};

/**
 * Obtiene solo los idiomas que tienen traducciones completas
 */
export const getAvailableLanguages = (translations: Record<string, any>): Partial<Record<Language, LanguageInfo>> => {
  return Object.fromEntries(
    Object.entries(languages).filter(([code]) => isLanguageAvailable(translations, code as Language))
  );
};

/**
 * Obtiene la lista de códigos de idiomas disponibles
 */
export const getAvailableLanguageCodes = (translations: Record<string, any>): Language[] => {
  return Object.keys(translations) as Language[];
};

/**
 * Verifica si hay inconsistencias entre languages y translations
 */
export const validateLanguageConsistency = (translations: Record<string, any>): {
  isValid: boolean;
  missingTranslations: Language[];
  extraLanguages: Language[];
} => {
  const configuredLanguages = Object.keys(languages) as Language[];
  const availableLanguages = Object.keys(translations) as Language[];
  
  const missingTranslations = configuredLanguages.filter(
    lang => !availableLanguages.includes(lang)
  );
  
  const extraLanguages = availableLanguages.filter(
    lang => !configuredLanguages.includes(lang)
  );
  
  return {
    isValid: missingTranslations.length === 0 && extraLanguages.length === 0,
    missingTranslations,
    extraLanguages
  };
};

/**
 * Obtiene información detallada sobre el estado de los idiomas
 */
export const getLanguageStatus = (translations: Record<string, any>): Partial<Record<Language, {
  configured: boolean;
  available: boolean;
  status: 'available' | 'configured-only' | 'missing';
}>> => {
  const status: Partial<Record<Language, any>> = {};
  
  Object.keys(languages).forEach(code => {
    const lang = code as Language;
    const configured = lang in languages;
    const available = lang in translations;
    
    status[lang] = {
      configured,
      available,
      status: available ? 'available' : configured ? 'configured-only' : 'missing'
    };
  });
  
  return status;
};

/**
 * Función de desarrollo: Muestra en consola el estado de los idiomas
 */
export const logLanguageStatus = (translations: Record<string, any>): void => {
  if (process.env.NODE_ENV === 'development') {
    const status = getLanguageStatus(translations);
    const validation = validateLanguageConsistency(translations);
    
    console.group('🌐 Language Status');
    console.table(status);
    
    if (!validation.isValid) {
      console.warn('⚠️ Language inconsistencies detected:');
      if (validation.missingTranslations.length > 0) {
        console.warn('Missing translations:', validation.missingTranslations);
      }
      if (validation.extraLanguages.length > 0) {
        console.warn('Extra languages:', validation.extraLanguages);
      }
    } else {
      console.log('✅ All languages are properly synchronized');
    }
    console.groupEnd();
  }
};
