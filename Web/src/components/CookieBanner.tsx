'use client';

import { useState, useEffect } from 'react';
import { useLanguage } from '@/lib/i18n/useLanguage';
import { useTheme } from '@/lib/theme/ThemeContext';
import { useClearDataModal } from '@/lib/context/ClearDataModalContext';
import { CookieLanguageSelector } from './CookieLanguageSelector';
import { clearAnalyticsData } from '@/lib/analytics';
import { ClearDataModal } from './ClearDataModal';

interface CookieBannerProps {
  onAccept: () => void;
  onReject: () => void;
}

export function CookieBanner({ onAccept, onReject }: CookieBannerProps) {
  const { t } = useLanguage();
  const { currentTheme } = useTheme();
  const { isOpen: showClearDataModal, openModal, closeModal } = useClearDataModal();
  const [isVisible, setIsVisible] = useState(false);
  const [showDetails, setShowDetails] = useState(false);

  useEffect(() => {
    // Check if user has already made a choice
    const cookieConsent = localStorage.getItem('cookieConsent');
    if (!cookieConsent) {
      setIsVisible(true);
    }
  }, []);

  const handleAccept = () => {
    localStorage.setItem('cookieConsent', 'accepted');
    localStorage.setItem('cookieConsentDate', new Date().toISOString());
    setIsVisible(false);
    onAccept();
  };

  const handleReject = () => {
    localStorage.setItem('cookieConsent', 'rejected');
    localStorage.setItem('cookieConsentDate', new Date().toISOString());
    setIsVisible(false);
    clearAnalyticsData();
    onReject();
  };

  const handleManagePreferences = () => {
    setShowDetails(!showDetails);
  };


  if (!isVisible) {
    return null;
  }

  return (
    <>
      <div className={`fixed bottom-0 left-0 right-0 z-50 backdrop-blur-md border-t shadow-lg ${
        currentTheme === 'dark'
          ? 'bg-gray-900/95 border-gray-700/60'
          : 'bg-white/95 border-gray-200/60'
      }`}>
        <div className="max-w-7xl mx-auto px-4 py-4 sm:px-6 lg:px-8">
          <div className="flex flex-col sm:flex-row items-start sm:items-center justify-between gap-4">
            <div className="flex-1">
              <div className="flex items-center gap-3 mb-3">
                <CookieLanguageSelector />
                <h3 className={`text-sm font-medium ${
                  currentTheme === 'dark' ? 'text-white' : 'text-gray-800'
                }`}>
                  {t('cookieTitle')}
                </h3>
              </div>
              <p className={`text-sm mb-3 leading-relaxed ${
                currentTheme === 'dark' ? 'text-gray-300' : 'text-gray-600'
              }`}>
                {t('cookieDescription')}
              </p>

              {showDetails && (
                <div className={`text-xs leading-relaxed mb-3 p-3 rounded-lg ${
                  currentTheme === 'dark' ? 'text-gray-400 bg-gray-800/50' : 'text-gray-500 bg-gray-100/50'
                }`}>
                  <p className="mb-2">
                    <strong>{t('cookieAnalytics')}</strong>
                  </p>
                  <p className="mb-2">
                    <strong>{t('cookieEssential')}</strong>
                  </p>
                  <p>
                    <strong>{t('cookieDataRetention')}</strong>
                  </p>
                </div>
              )}

              <div className="flex flex-wrap gap-2 text-xs">
                <button
                  onClick={handleManagePreferences}
                  className={`underline hover:no-underline ${
                    currentTheme === 'dark' ? 'text-blue-400' : 'text-blue-600'
                  }`}
                  title={t('cookieShowDetailsTooltip') || 'Show or hide detailed information about cookies'}
                >
                  {showDetails ? t('cookieHideDetails') : t('cookieManagePreferences')}
                </button>
                <button
                  onClick={() => openModal()}
                  className={`underline hover:no-underline ${
                    currentTheme === 'dark' ? 'text-red-400' : 'text-red-600'
                  }`}
                  title={t('cookieClearDataTooltip') || 'Clear all analytics data and reset cookie preferences'}
                >
                  {t('cookieClearData')}
                </button>
              </div>
            </div>
            <div className="flex flex-col sm:flex-row gap-3 w-full sm:w-auto">
              <button
                onClick={handleReject}
                className={`px-4 py-2.5 text-sm font-medium rounded-lg transition-all duration-200 ease-in-out focus:outline-none focus:ring-2 focus:ring-offset-2 ${
                  currentTheme === 'dark'
                    ? 'text-gray-300 bg-gray-800 hover:bg-gray-700 active:bg-gray-600 focus:ring-gray-500'
                    : 'text-gray-700 bg-gray-100 hover:bg-gray-200 active:bg-gray-300 focus:ring-gray-300'
                }`}
              >
                {t('cookieReject')}
              </button>
              <button
                onClick={handleAccept}
                className="px-4 py-2.5 text-sm font-medium text-white bg-blue-500 hover:bg-blue-600 active:bg-blue-700 rounded-lg transition-all duration-200 ease-in-out focus:outline-none focus:ring-2 focus:ring-blue-300 focus:ring-offset-2 shadow-sm"
              >
                {t('cookieAccept')}
              </button>
            </div>
          </div>
        </div>
      </div>

      {/* Clear Data Confirmation Modal */}
      <ClearDataModal
        isOpen={showClearDataModal}
        onClose={closeModal}
      />
    </>
  );
}