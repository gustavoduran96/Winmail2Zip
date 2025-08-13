'use client';

import { useState, useRef, useEffect } from 'react';
import { useLanguage } from '@/lib/i18n/useLanguage';
import { Language } from '@/lib/i18n';
import { FlagIcon } from './FlagIcon';

export function LanguageSelector() {
  const { currentLanguage, changeLanguage, languages } = useLanguage();
  const [isOpen, setIsOpen] = useState(false);
  const dropdownRef = useRef<HTMLDivElement>(null);

  useEffect(() => {
    function handleClickOutside(event: MouseEvent) {
      if (dropdownRef.current && !dropdownRef.current.contains(event.target as Node)) {
        setIsOpen(false);
      }
    }

    document.addEventListener('mousedown', handleClickOutside);
    return () => document.removeEventListener('mousedown', handleClickOutside);
  }, []);

  const currentLang = languages[currentLanguage];

  const handleToggle = () => {
    setIsOpen(!isOpen);
  };

  // Si no hay idioma actual, usar inglés como fallback
  if (!currentLang) {
    return null;
  }

  const handleLanguageChange = (language: Language) => {
    changeLanguage(language);
    setIsOpen(false);
  };

  return (
    <div className="relative" ref={dropdownRef}>
      <button
        onClick={handleToggle}
        className="flex items-center space-x-3 px-4 py-2 bg-surface-secondary hover:bg-surface-secondary/80 rounded-xl text-sm font-medium text-foreground transition-colors"
      >
        <FlagIcon language={currentLanguage} />
        <span>{currentLang.native}</span>
        <svg
          className={`w-4 h-4 transition-transform ${isOpen ? 'rotate-180' : ''}`}
          fill="none"
          stroke="currentColor"
          viewBox="0 0 24 24"
        >
          <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M19 9l-7 7-7-7" />
        </svg>
      </button>

      {isOpen && (
        <div className="absolute top-full mt-2 right-0 bg-surface rounded-2xl shadow-xl border border-border/50 py-2 min-w-[200px] z-50">
          {Object.entries(languages).map(([code, lang]) => (
            <button
              key={code}
              onClick={() => handleLanguageChange(code as Language)}
              className={`w-full px-4 py-2 text-left hover:bg-surface-secondary transition-colors ${
                currentLanguage === code ? 'bg-primary/10 text-primary' : 'text-foreground'
              }`}
            >
              <div className="flex items-center space-x-3">
                <FlagIcon language={code as Language} />
                <div className="flex flex-col">
                  <span className="font-medium text-sm">{(lang as any).native}</span>
                  <span className="text-xs text-secondary">{(lang as any).name}</span>
                </div>
              </div>
            </button>
          ))}
        </div>
      )}
    </div>
  );
}