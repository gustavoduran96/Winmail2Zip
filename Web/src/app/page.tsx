'use client';

import { useState, useRef } from 'react';
import Image from 'next/image';
import { useLanguage } from '@/lib/i18n/useLanguage';
import { useClearDataModal } from '@/lib/context/ClearDataModalContext';
import { LanguageSelector } from '@/components/LanguageSelector';
import { ThemeToggle } from '@/components/ThemeToggle';
import { SocialShare } from '@/components/SocialShare';
import { ClearDataModal } from '@/components/ClearDataModal';
import Link from 'next/link';

export default function Home() {
  const { t } = useLanguage();
  const { isOpen, openModal, closeModal } = useClearDataModal();
  const [status, setStatus] = useState<'idle' | 'loading' | 'processing' | 'success' | 'error'>('idle');
  const [statusMessage, setStatusMessage] = useState('');
  const [fileName, setFileName] = useState('');
  const [fileSize, setFileSize] = useState(0);
  const [attachmentCount, setAttachmentCount] = useState(0);
  const fileInputRef = useRef<HTMLInputElement>(null);

  const handleFileChange = async (event: React.ChangeEvent<HTMLInputElement>) => {
    const file = event.target.files?.[0];
    if (!file) return;

    setFileName(file.name);
    setFileSize(file.size);
    setStatus('loading');
    setStatusMessage(t('readingFile'));

    try {
      setStatus('processing');
      setStatusMessage(t('processingFile'));

      // Create FormData and send to API
      const formData = new FormData();
      formData.append('file', file);

      const response = await fetch('/api/convert', {
        method: 'POST',
        body: formData,
      });

      if (!response.ok) {
        const errorData = await response.json();

        // Check if it's an offline error
        if (errorData.offline) {
          throw new Error('You are offline. This feature requires an internet connection.');
        }

        throw new Error(errorData.error || 'Failed to process file');
      }

      // Get the ZIP file as blob
      const zipBlob = await response.blob();

      // Create download link
      const a = document.createElement('a');
      a.href = URL.createObjectURL(zipBlob);
      a.download = 'attachments.zip';
      a.click();

      setStatus('success');
      setStatusMessage(t('successMessage'));

      // Reset after 3 seconds
      setTimeout(() => {
        setStatus('idle');
        setStatusMessage('');
        setFileName('');
        setFileSize(0);
        setAttachmentCount(0);
        if (fileInputRef.current) {
          fileInputRef.current.value = '';
        }
      }, 3000);

    } catch (err) {
      setStatus('error');
      setStatusMessage(err instanceof Error ? err.message : t('errorMessage'));
    }
  };

  const handleDrop = (e: React.DragEvent) => {
    e.preventDefault();
    const {files} = e.dataTransfer;
    if (files.length > 0) {
      const file = files[0];
      if (file && file.name.toLowerCase().endsWith('.dat')) {
        // Create a mock event for the file
        const mockEvent = {
          target: { files: [file] }
        } as unknown as React.ChangeEvent<HTMLInputElement>;
        handleFileChange(mockEvent);
      }
    }
  };

  const handleDragOver = (e: React.DragEvent) => {
    e.preventDefault();
  };

  const getStatusIcon = () => {
    switch (status) {
      case 'loading':
      case 'processing':
        return (
          <div className="w-6 h-6 border-2 border-primary border-t-transparent rounded-full animate-spin" />
        );
      case 'success':
        return (
          <div className="w-6 h-6 bg-success rounded-full flex items-center justify-center">
            <svg className="w-4 h-4 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M5 13l4 4L19 7" />
            </svg>
          </div>
        );
      case 'error':
        return (
          <div className="w-6 h-6 bg-error rounded-full flex items-center justify-center">
            <svg className="w-4 h-4 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M6 18L18 6M6 6l12 12" />
            </svg>
          </div>
        );
      default:
        return (
          <div className="w-6 h-6 bg-primary rounded-full flex items-center justify-center">
            <svg className="w-4 h-4 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M7 16a4 4 0 01-.88-7.903A5 5 0 1115.9 6L16 6a5 5 0 011 9.9M15 13l-3-3m0 0l-3 3m3-3v12" />
            </svg>
          </div>
        );
    }
  };

  const formatFileSize = (bytes: number) => {
    if (bytes === 0) return `0 ${t('bytes')}`;
    const k = 1024;
    const sizes = [t('bytes'), t('kilobytes'), t('megabytes'), t('gigabytes')];
    const i = Math.floor(Math.log(bytes) / Math.log(k));
    return `${parseFloat((bytes / Math.pow(k, i)).toFixed(2))  } ${  sizes[i]}`;
  };

  return (
    <div className="min-h-screen bg-background flex items-center justify-center p-4">
      <div className="w-full max-w-md">
        {/* Header */}
        <div className="text-center mb-8 animate-fadeIn">
          <div className="flex justify-between items-center mb-4">
            <ThemeToggle />
            <LanguageSelector />
          </div>
          <div className="w-16 h-16 bg-primary rounded-2xl flex items-center justify-center mx-auto mb-4 shadow-lg">
            <svg className="w-8 h-8 text-white" fill="none" stroke="currentColor" viewBox="0 0 24 24">
              <path strokeLinecap="round" strokeLinejoin="round" strokeWidth={2} d="M20 13V6a2 2 0 00-2-2H6a2 2 0 00-2 2v7m16 0v5a2 2 0 01-2 2H6a2 2 0 01-2-2v-5m16 0h-2.586a1 1 0 00-.707.293l-2.414 2.414a1 1 0 01-.707.293h-3.172a1 1 0 01-.707-.293l-2.414-2.414A1 1 0 006.586 13H4" />
            </svg>
          </div>
          <h1 className="text-3xl font-bold text-foreground mb-2">{t('mainTitle')}</h1>
          <p className="text-secondary text-lg">{t('mainSubtitle')}</p>
        </div>

        {/* Main Card */}
        <div className="bg-surface rounded-3xl shadow-xl border border-border/50 p-8 animate-scaleIn">
          {/* File Upload Area */}
          <div
            className={`relative border-2 border-dashed rounded-2xl p-8 text-center transition-all duration-300 cursor-pointer hover:border-primary/50 hover:bg-surface-secondary/50 ${
              status === 'idle' ? 'border-border' : 'border-primary'
            }`}
            onDrop={handleDrop}
            onDragOver={handleDragOver}
            onClick={() => fileInputRef.current?.click()}
          >
            <input
              ref={fileInputRef}
              type="file"
              accept=".dat"
              onChange={handleFileChange}
              className="hidden"
            />

            <div className="flex flex-col items-center space-y-4">
              {getStatusIcon()}

              {status === 'idle' && (
                <>
                  <div className="text-foreground">
                    <p className="text-lg font-semibold mb-2">{t('dropFile')}</p>
                    <p className="text-secondary">{t('orClickToBrowse')}</p>
                  </div>
                  <div className="text-secondary text-sm">
                    <p>{t('supportsDatFiles')}</p>
                  </div>
                </>
              )}

              {status !== 'idle' && (
                <div className="text-foreground">
                  <p className="text-lg font-semibold mb-2">{statusMessage}</p>
                  {fileName && (
                    <div className="bg-surface-secondary rounded-xl p-3 mt-3">
                      <p className="text-sm font-medium text-foreground">{fileName}</p>
                      <p className="text-xs text-secondary">{formatFileSize(fileSize)}</p>
                      {attachmentCount > 0 && (
                        <p className="text-xs text-primary mt-1">{attachmentCount} {t('attachments')}</p>
                      )}
                    </div>
                  )}
                </div>
              )}
            </div>
          </div>

          {/* Status Bar */}
          {status !== 'idle' && (
            <div className="mt-6 bg-surface-secondary rounded-2xl p-4">
              <div className="flex items-center space-x-3">
                {getStatusIcon()}
                <div className="flex-1">
                  <p className="text-sm font-medium text-foreground">{statusMessage}</p>
                  {status === 'loading' || status === 'processing' ? (
                    <div className="w-full bg-border rounded-full h-1 mt-2">
                      <div className="bg-primary h-1 rounded-full animate-pulse" style={{ width: '60%' }} />
                    </div>
                  ) : null}
                </div>
              </div>
            </div>
          )}
        </div>

        {/* Footer */}
        <div className="text-center mt-8 animate-fadeIn">
          <p className="text-secondary text-sm">
            {t('footerDescription')}
          </p>
          <div className="text-secondary text-xs mt-2 space-y-1">
            <p>{t('filesProcessedTemporarily')}</p>
            <p>{t('noFilesStored')}</p>
            <p>{t('processingInMemory')}</p>
          </div>
          <div className="mt-4 flex flex-col items-center space-y-2">
            <Link
              href="/help"
              className="text-primary hover:text-primary-hover text-xs transition-colors"
            >
              {t('helpAndFaq')}
            </Link>
            <Link
              href="/privacy"
              className="text-primary hover:text-primary-hover text-xs transition-colors"
            >
              {t('learnMore')}
            </Link>
            <button
              onClick={openModal}
              className="text-red-500 hover:text-red-600 text-xs transition-colors underline hover:no-underline cursor-pointer"
              title={t('cookieClearDataTooltip') || 'Clear all analytics data and reset cookie preferences'}
            >
              {t('cookieClearDataLink')}
            </button>
          </div>

          {/* Social Share Section */}
          <div className="mt-6">
            <SocialShare />
          </div>
          <div className="mt-6 flex justify-center">
            <a
              href="https://www.buymeacoffee.com/servicioscreativos"
              target="_blank"
              rel="noopener noreferrer"
            >
              <Image
                src="https://cdn.buymeacoffee.com/buttons/v2/default-yellow.png"
                alt="Buy Me A Coffee"
                width={160}
                height={45}
                style={{ height: '45px', width: '160px' }}
              />
            </a>
          </div>
        </div>
      </div>

      {/* Clear Data Modal */}
      <ClearDataModal
        isOpen={isOpen}
        onClose={closeModal}
      />

    </div>
  );
}
