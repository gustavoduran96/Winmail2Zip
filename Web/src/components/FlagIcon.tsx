import { Language } from '@/lib/i18n';
import { useLanguage } from '@/lib/i18n/useLanguage';

interface FlagIconProps {
  language: Language;
  className?: string;
}

const flagEmojis: Record<Language, string> = {
  en: '🇺🇸', // Estados Unidos
  es: '🇪🇸', // España
  zh: '🇨🇳', // China
  hi: '🇮🇳', // India
  ar: '🇸🇦', // Arabia Saudita
  pt: '🇧🇷', // Brasil
  bn: '🇧🇩', // Bangladesh
  ru: '🇷🇺', // Rusia
  ja: '🇯🇵', // Japón
  de: '🇩🇪', // Alemania
};

export function FlagIcon({ language, className = '' }: FlagIconProps) {
  const { t } = useLanguage();

  return (
    <span
      className={`text-xl ${className}`}
      role="img"
      aria-label={`${t('flagOf')} ${language.toUpperCase()}`}
    >
      {flagEmojis[language]}
    </span>
  );
}