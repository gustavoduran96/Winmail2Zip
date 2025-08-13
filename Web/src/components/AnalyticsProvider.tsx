'use client';

import { useEffect } from 'react';
import { Analytics } from '@vercel/analytics/react';
import { SpeedInsights } from '@vercel/speed-insights/next';
import { CookieBanner } from './CookieBanner';
import { initGA, disableGA, isAnalyticsEnabled } from '@/lib/analytics';

export function AnalyticsProvider() {
  useEffect(() => {
    // Check if analytics is already enabled and initialize if needed
    if (isAnalyticsEnabled()) {
      initGA();
    }
  }, []);

  const handleAccept = () => {
    initGA();
  };

  const handleReject = () => {
    disableGA();
  };

  return (
    <>
      <CookieBanner
        onAccept={handleAccept}
        onReject={handleReject}
      />
      <Analytics />
      <SpeedInsights />
    </>
  );
}