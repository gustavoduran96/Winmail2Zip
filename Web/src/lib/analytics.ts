// Google Analytics configuration
const GA_TRACKING_ID = process.env.NEXT_PUBLIC_GA_ID || '';

// Extend Window interface for gtag
declare global {
  interface Window {
    dataLayer: unknown[];
    gtag: (...args: unknown[]) => void;
  }
}

// Initialize Google Analytics with enhanced privacy
export const initGA = () => {
  if (typeof window !== 'undefined' && GA_TRACKING_ID) {
    // Load Google Analytics script
    const script = document.createElement('script');
    script.async = true;
    script.src = `https://www.googletagmanager.com/gtag/js?id=${GA_TRACKING_ID}`;
    script.crossOrigin = 'anonymous';
    document.head.appendChild(script);

    // Initialize gtag with privacy-focused configuration
    window.dataLayer = window.dataLayer || [];
    function gtag(...args: unknown[]) {
      window.dataLayer.push(args);
    }
    gtag('js', new Date());
    gtag('config', GA_TRACKING_ID, {
      anonymize_ip: true,
      cookie_flags: 'SameSite=None;Secure',
      cookie_domain: 'auto',
      cookie_expires: 60 * 60 * 24 * 365, // 1 year
      send_page_view: true,
      allow_google_signals: false,
      allow_ad_personalization_signals: false,
      restrict_domain_parameter: true,
    });

    // Make gtag available globally
    window.gtag = gtag;
  }
};

// Disable Google Analytics
export const disableGA = () => {
  if (typeof window !== 'undefined') {
    // Remove Google Analytics cookies
    const cookies = document.cookie.split(';');
    cookies.forEach(cookie => {
      const [name] = cookie.split('=');
      if (name && name.trim().startsWith('_ga') || name && name.trim().startsWith('_gid') || name && name.trim().startsWith('_gat')) {
        document.cookie = `${name.trim()}=; expires=Thu, 01 Jan 1970 00:00:00 UTC; path=/; domain=${window.location.hostname};`;
      }
    });

    // Disable gtag
    if (window.gtag) {
      window.gtag('config', GA_TRACKING_ID, {
        send_page_view: false
      });
    }
  }
};

// Track page view with privacy considerations
export const trackPageView = (url: string) => {
  if (typeof window !== 'undefined' && window.gtag && isAnalyticsEnabled()) {
    window.gtag('config', GA_TRACKING_ID, {
      page_path: url,
      anonymize_ip: true,
    });
  }
};

// Track custom event with privacy considerations
export const trackEvent = (action: string, category: string, label?: string, value?: number) => {
  if (typeof window !== 'undefined' && window.gtag && isAnalyticsEnabled()) {
    window.gtag('event', action, {
      event_category: category,
      event_label: label,
      value,
      anonymize_ip: true,
    });
  }
};

// Check if analytics is enabled
export const isAnalyticsEnabled = (): boolean => {
  if (typeof window === 'undefined') return false;
  const consent = localStorage.getItem('cookieConsent');
  return consent === 'accepted';
};

// Clear all analytics data
export const clearAnalyticsData = () => {
  if (typeof window !== 'undefined') {

    // Clear localStorage preferences
    localStorage.removeItem('cookieConsent');
    localStorage.removeItem('cookieConsentDate');

    // Clear all Google Analytics cookies
    const cookies = document.cookie.split(';');
    let cookiesCleared = 0;
    cookies.forEach(cookie => {
      const [name] = cookie.split('=');
      if (name && name.trim().startsWith('_ga') || name && name.trim().startsWith('_gid') || name && name.trim().startsWith('_gat')) {
        document.cookie = `${name.trim()}=; expires=Thu, 01 Jan 1970 00:00:00 UTC; path=/; domain=${window.location.hostname};`;
        cookiesCleared++;
      }
    });

    // Clear sessionStorage
    sessionStorage.clear();

    // Clear IndexedDB (if available)
    if ('indexedDB' in window) {
      indexedDB.databases().then(databases => {
        databases.forEach(db => {
          if (db.name) {
            indexedDB.deleteDatabase(db.name);
          }
        });
      });
    }

    // Clear service worker registrations
    if ('serviceWorker' in navigator) {
      navigator.serviceWorker.getRegistrations().then(registrations => {
        registrations.forEach(registration => {
          registration.unregister();
        });
      });
    }

    // Disable analytics tracking
    disableGA();
  }
};