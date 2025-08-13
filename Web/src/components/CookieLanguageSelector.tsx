'use client';

import { useState, useRef, useEffect } from 'react';
import { useLanguage } from '@/lib/i18n/useLanguage';
import { useTheme } from '@/lib/theme/ThemeContext';
import { languages, Language } from '@/lib/i18n';

export function CookieLanguageSelector() {
  const { currentLanguage, changeLanguage, t } = useLanguage();
  const { currentTheme } = useTheme();
  const [isOpen, setIsOpen] = useState(false);
  const [dropdownPosition, setDropdownPosition] = useState<'top' | 'bottom'>('top');
  const [dropdownAlignment, setDropdownAlignment] = useState<'left' | 'right' | 'center'>('left');
  const dropdownRef = useRef<HTMLDivElement>(null);
  const buttonRef = useRef<HTMLButtonElement>(null);

  useEffect(() => {
    const handleClickOutside = (event: MouseEvent) => {
      if (dropdownRef.current && !dropdownRef.current.contains(event.target as Node)) {
        setIsOpen(false);
      }
    };

    const handleResize = () => {
      if (isOpen) {
        // Recalculate position on resize
        if (buttonRef.current) {
          const buttonRect = buttonRef.current.getBoundingClientRect();
          const viewportHeight = window.innerHeight;
          const viewportWidth = window.innerWidth;
          const dropdownHeight = Math.min(200, viewportHeight * 0.6); // Responsive height
          const dropdownWidth = 160;

          // Check vertical space
          const spaceAbove = buttonRect.top;
          const spaceBelow = viewportHeight - buttonRect.bottom;

          if (spaceAbove >= dropdownHeight || spaceAbove > spaceBelow) {
            setDropdownPosition('top');
          } else {
            setDropdownPosition('bottom');
          }

          // Check horizontal space
          const spaceLeft = buttonRect.left;
          const spaceRight = viewportWidth - buttonRect.right;

          if (spaceRight >= dropdownWidth) {
            setDropdownAlignment('left');
          } else if (spaceLeft >= dropdownWidth) {
            setDropdownAlignment('right');
          } else {
            setDropdownAlignment('center');
          }
        }
      }
    };

    document.addEventListener('mousedown', handleClickOutside);
    window.addEventListener('resize', handleResize);

    return () => {
      document.removeEventListener('mousedown', handleClickOutside);
      window.removeEventListener('resize', handleResize);
    };
  }, [isOpen]);

  // Effect to adjust dropdown position after it opens
  useEffect(() => {
    if (isOpen && dropdownRef.current) {
      const dropdown = dropdownRef.current;
      const dropdownRect = dropdown.getBoundingClientRect();
      const viewportHeight = window.innerHeight;
      const viewportWidth = window.innerWidth;

      // Check if dropdown is outside viewport and adjust if needed
      if (dropdownRect.top < 0) {
        // Dropdown is above viewport, move it below
        setDropdownPosition('bottom');
      } else if (dropdownRect.bottom > viewportHeight) {
        // Dropdown is below viewport, move it above
        setDropdownPosition('top');
      }

      if (dropdownRect.left < 0) {
        // Dropdown is left of viewport, align to left
        setDropdownAlignment('left');
      } else if (dropdownRect.right > viewportWidth) {
        // Dropdown is right of viewport, align to right
        setDropdownAlignment('right');
      }
    }
  }, [isOpen]);

  const handleLanguageChange = (language: string) => {
    changeLanguage(language as Language);
    setIsOpen(false);
  };

  const handleToggle = () => {
    if (!isOpen) {
      // Calculate optimal position when opening
      if (buttonRef.current) {
        const buttonRect = buttonRef.current.getBoundingClientRect();
        const viewportHeight = window.innerHeight;
        const viewportWidth = window.innerWidth;
        const dropdownHeight = Math.min(200, viewportHeight * 0.6); // Responsive height
        const dropdownWidth = 160;

        // Check if dropdown would fit above the button
        const spaceAbove = buttonRect.top;
        const spaceBelow = viewportHeight - buttonRect.bottom;

        // Choose the side with more space, but ensure minimum visibility
        if (spaceAbove >= dropdownHeight || spaceAbove > spaceBelow) {
          setDropdownPosition('top');
        } else {
          setDropdownPosition('bottom');
        }

        // Check horizontal space and adjust alignment
        const spaceLeft = buttonRect.left;
        const spaceRight = viewportWidth - buttonRect.right;

        if (spaceRight >= dropdownWidth) {
          // Enough space on the right, align to left
          setDropdownAlignment('left');
        } else if (spaceLeft >= dropdownWidth) {
          // Enough space on the left, align to right
          setDropdownAlignment('right');
        } else {
          // Not enough space on either side, center it
          setDropdownAlignment('center');
        }
      }
    }
    setIsOpen(!isOpen);
  };

  const getFlagIcon = (language: string) => {
    const flagMap: Record<string, string> = {
      en: '🇺🇸',
      es: '🇪🇸',
      zh: '🇨🇳',
      hi: '🇮🇳',
      ar: '🇸🇦',
      pt: '🇧🇷',
      bn: '🇧🇩',
      ru: '🇷🇺',
      ja: '🇯🇵',
      de: '🇩🇪'
    };
    return flagMap[language] || '🌐';
  };

  return (
    <div className="relative" ref={dropdownRef}>
      <button
        ref={buttonRef}
        onClick={handleToggle}
        className={`flex items-center justify-center w-8 h-8 rounded-md transition-colors border ${
          currentTheme === 'dark'
            ? 'text-gray-300 hover:bg-gray-700 border-gray-600'
            : 'text-gray-600 hover:bg-gray-100 border-gray-300'
        }`}
        aria-label={t('selectLanguage')}
        title={`${t('selectLanguage')} - ${languages[currentLanguage]?.native || currentLanguage}`}
      >
        <span className="text-sm">{getFlagIcon(currentLanguage)}</span>
      </button>

      {isOpen && (
        <div
          className={`absolute w-40 rounded-lg shadow-lg border py-1 z-50 ${
            dropdownPosition === 'top'
              ? 'bottom-full mb-1'
              : 'top-full mt-1'
          } ${
            dropdownAlignment === 'left' ? 'left-0' :
            dropdownAlignment === 'right' ? 'right-0' :
            'left-1/2 transform -translate-x-1/2'
          } ${
            currentTheme === 'dark'
              ? 'bg-gray-800 border-gray-600'
              : 'bg-white border-gray-200'
          }`}
          style={{
            maxHeight: '80vh',
            overflowY: 'auto'
          }}
        >
          {Object.entries(languages).map(([code, lang]) => (
            <button
              key={code}
              onClick={() => handleLanguageChange(code)}
              className={`w-full px-3 py-2 text-left text-sm flex items-center space-x-2 transition-colors ${
                currentLanguage === code
                  ? currentTheme === 'dark'
                    ? 'text-blue-400 bg-gray-700'
                    : 'text-blue-600 bg-blue-50'
                  : currentTheme === 'dark'
                    ? 'text-gray-300 hover:bg-gray-700'
                    : 'text-gray-700 hover:bg-gray-100'
              }`}
            >
              <span className="text-sm">{getFlagIcon(code)}</span>
              <span className="truncate">{lang.native}</span>
            </button>
          ))}
        </div>
      )}
    </div>
  );
}