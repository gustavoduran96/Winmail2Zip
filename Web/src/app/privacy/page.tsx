'use client';

import { useLanguage } from '@/lib/i18n/useLanguage';
import { LanguageSelector } from '@/components/LanguageSelector';
import { ThemeToggle } from '@/components/ThemeToggle';
import Link from 'next/link';

export default function PrivacyPage() {
  const { t } = useLanguage();

  return (
    <div className="min-h-screen bg-background p-4">
      <div className="max-w-4xl mx-auto pt-16">
        <div className="bg-surface rounded-3xl shadow-xl border border-border/50 p-8">
          {/* Header with language selector */}
          <div className="mb-6">
            {/* First row: Back button (left) */}
            <div className="flex justify-start mb-3">
              <Link href="/" className="text-primary hover:text-primary-hover text-sm">
                ← {t('backToHome') || 'Back to Home'}
              </Link>
            </div>
            
            {/* Second row: Theme and language controls (right) */}
            <div className="flex justify-end mb-3">
              <div className="flex items-center space-x-3">
                <ThemeToggle />
                <LanguageSelector />
              </div>
            </div>
            
            {/* Third row: Title */}
            <div className="mb-2">
              <h1 className="text-3xl font-bold text-foreground">{t('title')}</h1>
            </div>
          </div>

          <div className="space-y-6">
            <section>
              <h2 className="text-xl font-semibold text-foreground mb-3">{t('howProcessed')}</h2>
              <div className="bg-surface-secondary rounded-2xl p-4 space-y-3">
                <div className="flex items-start space-x-3">
                  <div className="w-6 h-6 bg-primary rounded-full flex items-center justify-center flex-shrink-0 mt-0.5">
                    <span className="text-white text-xs font-bold">1</span>
                  </div>
                  <div>
                    <p className="text-foreground font-medium">{t('step1.title')}</p>
                    <p className="text-secondary text-sm">{t('step1.description')}</p>
                  </div>
                </div>

                <div className="flex items-start space-x-3">
                  <div className="w-6 h-6 bg-primary rounded-full flex items-center justify-center flex-shrink-0 mt-0.5">
                    <span className="text-white text-xs font-bold">2</span>
                  </div>
                  <div>
                    <p className="text-foreground font-medium">{t('step2.title')}</p>
                    <p className="text-secondary text-sm">{t('step2.description')}</p>
                  </div>
                </div>

                <div className="flex items-start space-x-3">
                  <div className="w-6 h-6 bg-primary rounded-full flex items-center justify-center flex-shrink-0 mt-0.5">
                    <span className="text-white text-xs font-bold">3</span>
                  </div>
                  <div>
                    <p className="text-foreground font-medium">{t('step3.title')}</p>
                    <p className="text-secondary text-sm">{t('step3.description')}</p>
                  </div>
                </div>

                <div className="flex items-start space-x-3">
                  <div className="w-6 h-6 bg-success rounded-full flex items-center justify-center flex-shrink-0 mt-0.5">
                    <span className="text-white text-xs font-bold">4</span>
                  </div>
                  <div>
                    <p className="text-foreground font-medium">{t('step4.title')}</p>
                    <p className="text-secondary text-sm">{t('step4.description')}</p>
                  </div>
                </div>
              </div>
            </section>

            <section>
              <h2 className="text-xl font-semibold text-foreground mb-3">{t('whatWeDontDo')}</h2>
              <div className="space-y-2">
                <div className="flex items-center space-x-2">
                  <div className="w-2 h-2 bg-error rounded-full"></div>
                  <p className="text-secondary">{t('dontStore')}</p>
                </div>
                <div className="flex items-center space-x-2">
                  <div className="w-2 h-2 bg-error rounded-full"></div>
                  <p className="text-secondary">{t('dontAccess')}</p>
                </div>
                <div className="flex items-center space-x-2">
                  <div className="w-2 h-2 bg-error rounded-full"></div>
                  <p className="text-secondary">{t('dontShare')}</p>
                </div>
                <div className="flex items-center space-x-2">
                  <div className="w-2 h-2 bg-error rounded-full"></div>
                  <p className="text-secondary">{t('dontUse')}</p>
                </div>
              </div>
            </section>

            <section>
              <h2 className="text-xl font-semibold text-foreground mb-3">{t('technicalMeasures')}</h2>
              <div className="grid md:grid-cols-2 gap-4">
                <div className="bg-surface-secondary rounded-2xl p-4">
                  <h3 className="font-semibold text-foreground mb-2">{t('fileProcessing')}</h3>
                  <ul className="text-secondary text-sm space-y-1">
                    <li>• {t('isolatedDirectories')}</li>
                    <li>• {t('automaticCleanup')}</li>
                    <li>• {t('noPersistentStorage')}</li>
                    <li>• {t('memoryProcessing')}</li>
                  </ul>
                </div>

                <div className="bg-surface-secondary rounded-2xl p-4">
                  <h3 className="font-semibold text-foreground mb-2">{t('serverSecurity')}</h3>
                  <ul className="text-secondary text-sm space-y-1">
                    <li>• {t('httpsEncryption')}</li>
                    <li>• {t('tempPermissions')}</li>
                    <li>• {t('autoDeletion')}</li>
                    <li>• {t('noDatabaseStorage')}</li>
                  </ul>
                </div>
              </div>
            </section>

            <section>
              <h2 className="text-xl font-semibold text-foreground mb-3">{t('dataCollection')}</h2>
              <div className="bg-surface-secondary rounded-2xl p-4">
                <p className="text-secondary text-sm mb-3">
                  {t('minimalData')}
                </p>
                <ul className="text-secondary text-sm space-y-1">
                  <li>• {t('fileSize')}</li>
                  <li>• {t('attachmentCount')}</li>
                  <li>• {t('errorLogs')}</li>
                  <li>• {t('noPersonalInfo')}</li>
                </ul>
              </div>
            </section>

            <section>
              <h2 className="text-xl font-semibold text-foreground mb-3">{t('analyticsAndTracking')}</h2>
              <div className="bg-surface-secondary rounded-2xl p-4 space-y-4">
                <div>
                  <h3 className="font-semibold text-foreground mb-2">{t('googleAnalytics')}</h3>
                  <p className="text-secondary text-sm mb-2">{t('googleAnalyticsDesc')}</p>
                  <ul className="text-secondary text-sm space-y-1 ml-4">
                    <li>• {t('anonymizedData')}</li>
                    <li>• {t('noPersonalTracking')}</li>
                    <li>• {t('dataRetention26Months')}</li>
                    <li>• {t('canBeDisabled')}</li>
                  </ul>
                </div>

                <div>
                  <h3 className="font-semibold text-foreground mb-2">{t('vercelAnalytics')}</h3>
                  <p className="text-secondary text-sm mb-2">{t('vercelAnalyticsDesc')}</p>
                  <ul className="text-secondary text-sm space-y-1 ml-4">
                    <li>• {t('performanceMetrics')}</li>
                    <li>• {t('errorTracking')}</li>
                    <li>• {t('noPersonalData')}</li>
                    <li>• {t('automaticCollection')}</li>
                  </ul>
                </div>

                <div>
                  <h3 className="font-semibold text-foreground mb-2">{t('vercelSpeedInsights')}</h3>
                  <p className="text-secondary text-sm mb-2">{t('vercelSpeedInsightsDesc')}</p>
                  <ul className="text-secondary text-sm space-y-1 ml-4">
                    <li>• {t('pageLoadTimes')}</li>
                    <li>• {t('userExperienceMetrics')}</li>
                    <li>• {t('anonymizedPerformance')}</li>
                    <li>• {t('noUserIdentification')}</li>
                  </ul>
                </div>
              </div>
            </section>

            <section>
              <h2 className="text-xl font-semibold text-foreground mb-3">{t('pwaAndOfflinePrivacy')}</h2>
              <div className="bg-surface-secondary rounded-2xl p-4 space-y-4">
                <div>
                  <h3 className="font-semibold text-foreground mb-2">{t('pwaDataHandling')}</h3>
                  <p className="text-secondary text-sm mb-2">{t('pwaDataHandlingDesc')}</p>
                  <ul className="text-secondary text-sm space-y-1 ml-4">
                    <li>• {t('pwaLocalStorage')}</li>
                    <li>• {t('pwaCacheStorage')}</li>
                    <li>• {t('pwaIndexedDB')}</li>
                    <li>• {t('pwaServiceWorker')}</li>
                  </ul>
                </div>

                <div>
                  <h3 className="font-semibold text-foreground mb-2">{t('offlineDataPrivacy')}</h3>
                  <p className="text-secondary text-sm mb-2">{t('offlineDataPrivacyDesc')}</p>
                  <ul className="text-secondary text-sm space-y-1 ml-4">
                    <li>• {t('offlineNoFileStorage')}</li>
                    <li>• {t('offlineNoDataCollection')}</li>
                    <li>• {t('offlineLocalOnly')}</li>
                    <li>• {t('offlineUserControl')}</li>
                  </ul>
                </div>

                <div>
                  <h3 className="font-semibold text-foreground mb-2">{t('pwaPermissions')}</h3>
                  <p className="text-secondary text-sm mb-2">{t('pwaPermissionsDesc')}</p>
                  <ul className="text-secondary text-sm space-y-1 ml-4">
                    <li>• {t('pwaNotifications')}</li>
                    <li>• {t('pwaBackgroundSync')}</li>
                    <li>• {t('pwaOfflineAccess')}</li>
                    <li>• {t('pwaInstallPrompt')}</li>
                  </ul>
                </div>

                <div className="bg-warning/10 rounded-xl p-4">
                  <h4 className="font-semibold text-foreground mb-2">{t('pwaImportantNote')}</h4>
                  <p className="text-secondary text-sm">
                    {t('pwaImportantNoteDesc')}
                  </p>
                </div>
              </div>
            </section>

            <section>
              <h2 className="text-xl font-semibold text-foreground mb-3">{t('openSource')}</h2>
              <div className="bg-surface-secondary rounded-2xl p-4">
                <p className="text-secondary text-sm mb-3">
                  {t('openSourceDesc')}
                </p>
                <ul className="text-secondary text-sm space-y-1">
                  <li>• {t('reviewCode')}</li>
                  <li>• {t('runOwnServer')}</li>
                  <li>• {t('modifyCode')}</li>
                  <li>• {t('contribute')}</li>
                </ul>
              </div>
            </section>

            <div className="text-center pt-6">
              <Link
                href="/"
                className="inline-flex items-center px-6 py-3 bg-primary text-white rounded-2xl font-medium hover:bg-primary-hover transition-colors"
              >
                {t('backToConverter')}
              </Link>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}