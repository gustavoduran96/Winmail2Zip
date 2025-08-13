import { Language, LanguageInfo } from './types';

export const languages: Record<Language, LanguageInfo> = {
  en: { name: 'English', native: 'English' },
  es: { name: 'Spanish', native: 'Español' },
  zh: { name: 'Chinese', native: '中文' },
  hi: { name: 'Hindi', native: 'हिन्दी' },
  ar: { name: 'Arabic', native: 'العربية' },
  pt: { name: 'Portuguese', native: 'Português' },
  bn: { name: 'Bengali', native: 'বাংলা' },
  ru: { name: 'Russian', native: 'Русский' },
  ja: { name: 'Japanese', native: '日本語' },
  de: { name: 'German', native: 'Deutsch' },
};
