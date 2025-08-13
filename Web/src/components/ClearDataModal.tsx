'use client';

import { useLanguage } from '@/lib/i18n/useLanguage';
import { useTheme } from '@/lib/theme/ThemeContext';
import { clearAnalyticsData } from '@/lib/analytics';

interface ClearDataModalProps {
  isOpen: boolean;
  onClose: () => void;
}

export function ClearDataModal({ isOpen, onClose }: ClearDataModalProps) {
  const { t } = useLanguage();
  const { currentTheme } = useTheme();

  if (!isOpen) return null;

  const handleConfirm = () => {
    // Clear all analytics data and reset cookie consent
    clearAnalyticsData();
    localStorage.removeItem('cookieConsent');
    localStorage.removeItem('cookieConsentDate');

    // Close the modal
    onClose();

    // Always force a complete page refresh to clear all stored data
    // This ensures the user sees a clear confirmation that something happened
    setTimeout(() => {
      window.location.reload();
    }, 500); // Small delay to ensure all data is cleared
  };

  return (
    <div className="fixed inset-0 z-50 flex items-center justify-center">
      {/* Backdrop */}
      <div
        className="absolute inset-0 bg-black/50 backdrop-blur-sm"
        onClick={onClose}
      />

      {/* Modal */}
      <div className={`relative w-full max-w-md mx-4 p-6 rounded-lg shadow-xl ${
        currentTheme === 'dark'
          ? 'bg-gray-800 border border-gray-700'
          : 'bg-white border border-gray-200'
      }`}>
        {/* Header */}
        <div className="flex items-center justify-between mb-4">
          <h3 className={`text-lg font-semibold ${
            currentTheme === 'dark' ? 'text-white' : 'text-gray-900'
          }`}>
            {t('cookieClearDataConfirmTitle') || 'Confirmar borrado de datos'}
          </h3>
          <button
            onClick={onClose}
            className={`p-1 rounded-full hover:bg-opacity-20 ${
              currentTheme === 'dark'
                ? 'text-gray-400 hover:bg-gray-600'
                : 'text-gray-500 hover:bg-gray-200'
            }`}
          >
            <svg className="w-5 h-5" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
            </svg>
          </button>
        </div>

        {/* Content */}
        <div className={`mb-6 ${
          currentTheme === 'dark' ? 'text-gray-300' : 'text-gray-600'
        }`}>
          <p className="mb-4">
            {t('cookieClearDataConfirmMessage') || '¿Estás seguro de que quieres borrar todos los datos? Esta acción:'}
          </p>

          <ul className="space-y-2 text-sm">
            <li className="flex items-start gap-2">
              <svg className="w-4 h-4 mt-0.5 text-red-500 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
              </svg>
              <span>{t('cookieClearDataAnalytics') || 'Eliminará todos los datos de análisis de Google Analytics'}</span>
            </li>
            <li className="flex items-start gap-2">
              <svg className="w-4 h-4 mt-0.5 text-red-500 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
              </svg>
              <span>{t('cookieClearDataPreferences') || 'Restablecerá tus preferencias de cookies'}</span>
            </li>
            <li className="flex items-start gap-2">
              <svg className="w-4 h-4 mt-0.5 text-red-500 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
              </svg>
              <span>{t('cookieClearDataLocalStorage') || 'Limpiará el almacenamiento local del navegador'}</span>
            </li>
            <li className="flex items-start gap-2">
              <svg className="w-4 h-4 mt-0.5 text-red-500 flex-shrink-0" fill="none" stroke="currentColor" viewBox="0 0 24 24">
                <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
              </svg>
              <span>{t('cookieClearDataBanner') || 'Mostrará nuevamente el banner de cookies'}</span>
            </li>
          </ul>

          <p className="mt-4 text-sm text-amber-600 dark:text-amber-400">
            <strong>{t('cookieClearDataWarning') || 'Nota:'}</strong> {t('cookieClearDataWarningText') || 'Esta acción no se puede deshacer.'}
          </p>
        </div>

        {/* Actions */}
        <div className="flex gap-3">
          <button
            onClick={onClose}
            className={`flex-1 px-4 py-2 text-sm font-medium rounded-lg transition-all duration-200 ${
              currentTheme === 'dark'
                ? 'text-gray-300 bg-gray-700 hover:bg-gray-600 active:bg-gray-500'
                : 'text-gray-700 bg-gray-100 hover:bg-gray-200 active:bg-gray-300'
            }`}
          >
            {t('cookieClearDataCancel') || 'Cancelar'}
          </button>
          <button
            onClick={handleConfirm}
            className="flex-1 px-4 py-2 text-sm font-medium text-white bg-red-500 hover:bg-red-600 active:bg-red-700 rounded-lg transition-all duration-200 shadow-sm"
          >
            {t('cookieClearDataConfirm') || 'Sí, borrar todo'}
          </button>
        </div>
      </div>
    </div>
  );
}
