'use client';

import React, { createContext, useContext, useState, useEffect, ReactNode } from 'react';
import { Language, availableLanguages, translations } from './index';
import { useLanguageValidation } from './useLanguageValidation';

interface LanguageContextType {
  currentLanguage: Language;
  changeLanguage: (language: Language) => void;
  t: (key: string) => string;
  languages: Partial<Record<Language, { name: string; native: string }>>;
  isRTL: boolean;
}

const LanguageContext = createContext<LanguageContextType | undefined>(undefined);

export function LanguageProvider({ children }: { children: ReactNode }) {
  const [currentLanguage, setCurrentLanguage] = useState<Language>('en');
  const [isHydrated, setIsHydrated] = useState(false);
  
  // Validar consistencia de idiomas en desarrollo
  useLanguageValidation();

  useEffect(() => {
    setIsHydrated(true);

    // Try to get language from localStorage
    const savedLanguage = localStorage.getItem('language') as Language;
    if (savedLanguage && availableLanguages[savedLanguage]) {
      setCurrentLanguage(savedLanguage);
    } else {
      // Try to detect from browser
      const browserLanguage = navigator.language.split('-')[0];
      const detectedLanguage = Object.keys(availableLanguages).find(
        lang => lang === browserLanguage
      ) as Language;

      if (detectedLanguage) {
        setCurrentLanguage(detectedLanguage);
      }
    }
  }, []);

  // Only access browser APIs after hydration
  const changeLanguage = (language: Language) => {
    if (isHydrated && availableLanguages[language]) {
      setCurrentLanguage(language);
      localStorage.setItem('language', language);
    }
  };

  const t = (key: string) => {
    const translation = translations[currentLanguage as keyof typeof translations];
    const keys = key.split('.');
    let value: unknown = translation;

    for (const k of keys) {
      if (value && typeof value === 'object' && k in value) {
        value = (value as Record<string, unknown>)[k];
      } else {
        return key; // Return key if translation not found
      }
    }

    return typeof value === 'string' ? value : key;
  };

  const value: LanguageContextType = {
    currentLanguage,
    changeLanguage,
    t,
    languages: availableLanguages,
    isRTL: currentLanguage === 'ar'
  };

  return (
    <LanguageContext.Provider value={value}>
      {children}
    </LanguageContext.Provider>
  );
}

export function useLanguage() {
  const context = useContext(LanguageContext);
  if (context === undefined) {
    throw new Error('useLanguage must be used within a LanguageProvider');
  }
  return context;
}