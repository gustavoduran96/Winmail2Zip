'use client';

import { useLanguage } from '@/lib/i18n/useLanguage';
import { LanguageSelector } from '@/components/LanguageSelector';
import { ThemeToggle } from '@/components/ThemeToggle';
import Link from 'next/link';

export default function HelpPage() {
  const { t } = useLanguage();

  return (
    <div className="min-h-screen bg-background p-4">
      <div className="max-w-4xl mx-auto pt-16">
        <div className="bg-surface rounded-3xl shadow-xl border border-border/50 p-8">
          {/* Header */}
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
            
            {/* Third row: Title and subtitle */}
            <div className="mb-2">
              <h1 className="text-3xl font-bold text-foreground mb-2">{t('helpTitle')}</h1>
              <p className="text-secondary">{t('helpSubtitle')}</p>
            </div>
          </div>

          <div className="space-y-8">
            {/* What is winmail.dat */}
            <section>
              <h2 className="text-2xl font-semibold text-foreground mb-4">{t('whatIsWinmail')}</h2>
              <div className="bg-surface-secondary rounded-2xl p-6">
                <p className="text-foreground mb-4">
                  {t('whatIsWinmailDesc')}
                </p>
                <p className="text-foreground">
                  {t('whatIsWinmailDesc2')}
                </p>
              </div>
            </section>

            {/* Advanced Decoding Technology */}
            <section>
              <h2 className="text-2xl font-semibold text-foreground mb-4">{t('advancedTechnology')}</h2>
              <div className="bg-surface-secondary rounded-2xl p-6">
                <p className="text-foreground mb-4">
                  {t('advancedTechnologyDesc')}
                </p>
                <div className="grid md:grid-cols-2 gap-4">
                  <div className="space-y-2">
                    <h3 className="font-semibold text-foreground">{t('universalDecoder')}</h3>
                    <ul className="text-secondary text-sm space-y-1">
                      <li>• {t('detectsFileTypes')}</li>
                      <li>• {t('handlesMultipleFormats')}</li>
                      <li>• {t('robustExtraction')}</li>
                    </ul>
                  </div>
                  <div className="space-y-2">
                    <h3 className="font-semibold text-foreground">{t('tnefSupport')}</h3>
                    <ul className="text-secondary text-sm space-y-1">
                      <li>• {t('standardTnef')}</li>
                      <li>• {t('outlookCompatibility')}</li>
                      <li>• {t('attachmentExtraction')}</li>
                    </ul>
                  </div>
                </div>
              </div>
            </section>

            {/* How to use */}
            <section>
              <h2 className="text-2xl font-semibold text-foreground mb-4">{t('howToUse')}</h2>
              <div className="grid md:grid-cols-3 gap-4">
                <div className="bg-surface-secondary rounded-2xl p-6">
                  <div className="w-12 h-12 bg-primary rounded-xl flex items-center justify-center mb-4">
                    <span className="text-white font-bold text-lg">1</span>
                  </div>
                  <h3 className="font-semibold text-foreground mb-2">{t('step1Title')}</h3>
                  <p className="text-secondary text-sm">
                    {t('step1Desc')}
                  </p>
                </div>

                <div className="bg-surface-secondary rounded-2xl p-6">
                  <div className="w-12 h-12 bg-primary rounded-xl flex items-center justify-center mb-4">
                    <span className="text-white font-bold text-lg">2</span>
                  </div>
                  <h3 className="font-semibold text-foreground mb-2">{t('step2Title')}</h3>
                  <p className="text-secondary text-sm">
                    {t('step2Desc')}
                  </p>
                </div>

                <div className="bg-surface-secondary rounded-2xl p-6">
                  <div className="w-12 h-12 bg-primary rounded-xl flex items-center justify-center mb-4">
                    <span className="text-white font-bold text-lg">3</span>
                  </div>
                  <h3 className="font-semibold text-foreground mb-2">{t('step3Title')}</h3>
                  <p className="text-secondary text-sm">
                    {t('step3Desc')}
                  </p>
                </div>
              </div>
            </section>

            {/* FAQ */}
            <section>
              <h2 className="text-2xl font-semibold text-foreground mb-4">{t('faqTitle')}</h2>
              <div className="space-y-4">
                <div className="bg-surface-secondary rounded-2xl p-6">
                  <h3 className="font-semibold text-foreground mb-2">{t('faqFree')}</h3>
                  <p className="text-secondary">
                    {t('faqFreeAnswer')}
                  </p>
                </div>

                <div className="bg-surface-secondary rounded-2xl p-6">
                  <h3 className="font-semibold text-foreground mb-2">{t('faqSecure')}</h3>
                  <p className="text-secondary">
                    {t('faqSecureAnswer')}
                  </p>
                </div>

                <div className="bg-surface-secondary rounded-2xl p-6">
                  <h3 className="font-semibold text-foreground mb-2">{t('faqFormats')}</h3>
                  <p className="text-secondary">
                    {t('faqFormatsAnswer')}
                  </p>
                </div>

                <div className="bg-surface-secondary rounded-2xl p-6">
                  <h3 className="font-semibold text-foreground mb-2">{t('faqSoftware')}</h3>
                  <p className="text-secondary">
                    {t('faqSoftwareAnswer')}
                  </p>
                </div>
              </div>
            </section>

            {/* PWA and Offline Features */}
            <section>
              <h2 className="text-2xl font-semibold text-foreground mb-4">{t('pwaFeaturesTitle')}</h2>
              <div className="bg-surface-secondary rounded-2xl p-6">
                <p className="text-foreground mb-4">
                  {t('pwaFeaturesDesc')}
                </p>

                <div className="grid md:grid-cols-2 gap-4 mb-6">
                  <div className="space-y-3">
                    <h3 className="font-semibold text-foreground">{t('pwaOnlineFeatures')}</h3>
                    <ul className="text-secondary text-sm space-y-2">
                      <li className="flex items-start space-x-2">
                        <span className="text-success">✅</span>
                        <span>{t('pwaFileConversion')}</span>
                      </li>
                      <li className="flex items-start space-x-2">
                        <span className="text-success">✅</span>
                        <span>{t('pwaRealTimeProcessing')}</span>
                      </li>
                      <li className="flex items-start space-x-2">
                        <span className="text-success">✅</span>
                        <span>{t('pwaServerCommunication')}</span>
                      </li>
                    </ul>
                  </div>

                  <div className="space-y-3">
                    <h3 className="font-semibold text-foreground">{t('pwaOfflineFeatures')}</h3>
                    <ul className="text-secondary text-sm space-y-2">
                      <li className="flex items-start space-x-2">
                        <span className="text-success">✅</span>
                        <span>{t('pwaOfflineNavigation')}</span>
                      </li>
                      <li className="flex items-start space-x-2">
                        <span className="text-success">✅</span>
                        <span>{t('pwaOfflineDocumentation')}</span>
                      </li>
                      <li className="flex items-start space-x-2">
                        <span className="text-warning">⚠️</span>
                        <span>{t('pwaOfflineFileConversion')}</span>
                      </li>
                    </ul>
                  </div>
                </div>

                <div className="bg-primary/10 rounded-xl p-4">
                  <h4 className="font-semibold text-foreground mb-2">{t('pwaInstallationTitle')}</h4>
                  <p className="text-secondary text-sm mb-3">
                    {t('pwaInstallationDesc')}
                  </p>
                  <div className="text-xs text-secondary space-y-1">
                    <p><strong>Desktop:</strong> {t('pwaInstallationDesktop')}</p>
                    <p><strong>Mobile:</strong> {t('pwaInstallationMobile')}</p>
                  </div>
                </div>
              </div>
            </section>

            {/* PWA FAQ */}
            <section>
              <h2 className="text-2xl font-semibold text-foreground mb-4">{t('pwaFaqTitle')}</h2>
              <div className="space-y-4">
                <div className="bg-surface-secondary rounded-2xl p-6">
                  <h3 className="font-semibold text-foreground mb-2">{t('pwaFaqOffline')}</h3>
                  <p className="text-secondary">
                    {t('pwaFaqOfflineAnswer')}
                  </p>
                </div>

                <div className="bg-surface-secondary rounded-2xl p-6">
                  <h3 className="font-semibold text-foreground mb-2">{t('pwaFaqInstallation')}</h3>
                  <p className="text-secondary">
                    {t('pwaFaqInstallationAnswer')}
                  </p>
                </div>

                <div className="bg-surface-secondary rounded-2xl p-6">
                  <h3 className="font-semibold text-foreground mb-2">{t('pwaFaqUpdates')}</h3>
                  <p className="text-secondary">
                    {t('pwaFaqUpdatesAnswer')}
                  </p>
                </div>

                <div className="bg-surface-secondary rounded-2xl p-6">
                  <h3 className="font-semibold text-foreground mb-2">{t('pwaFaqCompatibility')}</h3>
                  <p className="text-secondary">
                    {t('pwaFaqCompatibilityAnswer')}
                  </p>
                </div>
              </div>
            </section>

            {/* Troubleshooting */}
            <section>
              <h2 className="text-2xl font-semibold text-foreground mb-4">{t('troubleshooting')}</h2>
              <div className="bg-surface-secondary rounded-2xl p-6">
                <div className="space-y-4">
                  <div>
                    <h3 className="font-semibold text-foreground mb-2">{t('troubleUpload')}</h3>
                    <p className="text-secondary text-sm">
                      {t('troubleUploadDesc')}
                    </p>
                  </div>

                  <div>
                    <h3 className="font-semibold text-foreground mb-2">{t('troubleSlow')}</h3>
                    <p className="text-secondary text-sm">
                      {t('troubleSlowDesc')}
                    </p>
                  </div>

                  <div>
                    <h3 className="font-semibold text-foreground mb-2">{t('troubleDownload')}</h3>
                    <p className="text-secondary text-sm">
                      {t('troubleDownloadDesc')}
                    </p>
                  </div>
                </div>
              </div>
            </section>

            {/* Back to converter */}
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