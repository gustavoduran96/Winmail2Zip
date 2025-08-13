import type { Metadata } from "next";
import { Geist, Geist_Mono } from "next/font/google";
import "./globals.css";
import { LanguageProvider } from "@/lib/i18n/LanguageContext";
import { ThemeProvider } from "@/lib/theme/ThemeContext";
import { ClearDataModalProvider } from "@/lib/context/ClearDataModalContext";
import { SchemaMarkup } from "@/components/SchemaMarkup";
import { AnalyticsProvider } from "@/components/AnalyticsProvider";
import { ServiceWorkerRegistration } from "@/components/ServiceWorkerRegistration";
import { ErrorBoundary } from "@/components/ErrorBoundary";
import { HydrationSuppressor } from "@/components/HydrationSuppressor";

const geistSans = Geist({
  variable: "--font-geist-sans",
  subsets: ["latin"],
  display: 'swap',
  preload: true,
});

const geistMono = Geist_Mono({
  variable: "--font-geist-mono",
  subsets: ["latin"],
  display: 'swap',
  preload: true,
});

export const metadata: Metadata = {
  title: "Winmail2ZIP - Free Online winmail.dat to ZIP Converter | No Registration",
  description: "Convert Microsoft Outlook winmail.dat files to ZIP archives instantly. Free online converter with drag & drop. Extract email attachments without Outlook. No registration required.",
  keywords: [
    "winmail.dat converter",
    "convert winmail.dat to zip",
    "outlook winmail.dat extractor",
    "tnef to zip converter",
    "winmail.dat to zip online",
    "extract attachments from winmail.dat",
    "convert outlook attachments",
    "winmail.dat file converter",
    "tnef file extractor",
    "outlook email attachments converter",
    "free winmail.dat converter",
    "online winmail.dat converter",
    "winmail.dat to zip mac",
    "winmail.dat to zip windows",
    "extract files from winmail.dat",
    "convert winmail.dat without outlook",
    "winmail.dat extractor online",
    "tnef converter free"
  ],
  authors: [{ name: "Winmail2ZIP", url: "https://winmail2ZIP.com" }],
  creator: "Winmail2ZIP",
  publisher: "Winmail2ZIP",
  formatDetection: {
    email: false,
    address: false,
    telephone: false,
  },
  metadataBase: new URL('https://winmail2ZIP.com'),
  alternates: {
    canonical: '/',
    languages: {
      'en': '/',
      'es': '/',
      'zh': '/',
      'hi': '/',
      'ar': '/',
      'pt': '/',
      'bn': '/',
      'ru': '/',
      'ja': '/',
      'de': '/',
    },
  },
  openGraph: {
    title: "Winmail2ZIP - Free Online winmail.dat to ZIP Converter",
    description: "Convert Microsoft Outlook winmail.dat files to ZIP archives instantly. Free online converter with drag & drop. No registration required.",
    url: 'https://winmail2ZIP.com',
    siteName: 'Winmail2ZIP',
    images: [
      {
        url: '/og-image.png',
        width: 1200,
        height: 630,
        alt: 'Winmail2ZIP - Convert winmail.dat to ZIP',
        type: 'image/png',
      },
    ],
    locale: 'en_US',
    type: 'website',
    countryName: 'United States',
  },
  twitter: {
    card: 'summary_large_image',
    title: "Winmail2ZIP - Free Online winmail.dat to ZIP Converter",
    description: "Convert Microsoft Outlook winmail.dat files to ZIP archives instantly. Free online converter with drag & drop.",
    images: ['/og-image.png'],
    creator: '@winmail2ZIP',
    site: '@winmail2ZIP',
  },
  robots: {
    index: true,
    follow: true,
    googleBot: {
      index: true,
      follow: true,
      'max-video-preview': -1,
      'max-image-preview': 'large',
      'max-snippet': -1,
    },
  },
  verification: {
    google: process.env.GOOGLE_SITE_VERIFICATION,
    yandex: process.env.YANDEX_SITE_VERIFICATION,
    yahoo: process.env.YAHOO_SITE_VERIFICATION,
  },
  appleWebApp: {
    capable: true,
    statusBarStyle: "default",
    title: "Winmail2ZIP",
    startupImage: [
      {
        url: '/icon-512.png',
        media: '(device-width: 320px) and (device-height: 568px) and (-webkit-device-pixel-ratio: 2)',
      },
      {
        url: '/icon-512.png',
        media: '(device-width: 375px) and (device-height: 667px) and (-webkit-device-pixel-ratio: 2)',
      },
      {
        url: '/icon-512.png',
        media: '(device-width: 414px) and (device-height: 736px) and (-webkit-device-pixel-ratio: 3)',
      },
    ],
  },
  other: {
    'mobile-web-app-capable': 'yes',
    'msapplication-TileColor': '#007aff',
    'msapplication-config': '/browserconfig.xml',
    'theme-color': '#007aff',
    'color-scheme': 'light dark',
  },
};

export const viewport = {
  width: 'device-width',
  initialScale: 1,
  maximumScale: 5,
  userScalable: true,
  themeColor: '#007aff',
  viewportFit: 'cover',
  colorScheme: 'light dark',
};

export default function RootLayout({
  children,
}: Readonly<{
  children: React.ReactNode;
}>) {
  return (
    <html lang="en" className="h-full">
      <head>
        {/* Security meta tags */}
        <meta httpEquiv="X-UA-Compatible" content="IE=edge" />
        <meta name="referrer" content="strict-origin-when-cross-origin" />
        <meta name="format-detection" content="telephone=no" />

        {/* Hreflang tags for International SEO */}
        <link rel="alternate" hrefLang="en" href="https://winmail2ZIP.com/" />
        <link rel="alternate" hrefLang="es" href="https://winmail2ZIP.com/" />
        <link rel="alternate" hrefLang="zh" href="https://winmail2ZIP.com/" />
        <link rel="alternate" hrefLang="hi" href="https://winmail2ZIP.com/" />
        <link rel="alternate" hrefLang="ar" href="https://winmail2ZIP.com/" />
        <link rel="alternate" hrefLang="pt" href="https://winmail2ZIP.com/" />
        <link rel="alternate" hrefLang="bn" href="https://winmail2ZIP.com/" />
        <link rel="alternate" hrefLang="ru" href="https://winmail2ZIP.com/" />
        <link rel="alternate" hrefLang="ja" href="https://winmail2ZIP.com/" />
        <link rel="alternate" hrefLang="de" href="https://winmail2ZIP.com/" />
        <link rel="alternate" hrefLang="x-default" href="https://winmail2ZIP.com/" />

        {/* PWA and SEO enhancements */}
        <link rel="manifest" href="/manifest.json" />
        <link rel="icon" href="/favicon.ico" />
        <link rel="apple-touch-icon" href="/icon-192.png" />
        <link rel="apple-touch-icon" sizes="192x192" href="/icon-192.png" />
        <link rel="apple-touch-icon" sizes="512x512" href="/icon-512.png" />
        <meta name="theme-color" content="#007aff" />
        <meta name="msapplication-TileColor" content="#007aff" />
        <meta name="msapplication-config" content="/browserconfig.xml" />

        {/* PWA specific meta tags */}
        <meta name="mobile-web-app-capable" content="yes" />
        <meta name="apple-mobile-web-app-capable" content="yes" />
        <meta name="apple-mobile-web-app-status-bar-style" content="default" />
        <meta name="apple-mobile-web-app-title" content="Winmail2ZIP" />
        <meta name="application-name" content="Winmail2ZIP" />
        <meta name="msapplication-TileImage" content="/icon-192.png" />

        {/* Preconnect to external domains for performance */}
        <link rel="preconnect" href="https://www.google-analytics.com" />
        <link rel="preconnect" href="https://fonts.googleapis.com" />
        <link rel="preconnect" href="https://fonts.gstatic.com" crossOrigin="anonymous" />

        {/* DNS prefetch for performance */}
        <link rel="dns-prefetch" href="//www.google-analytics.com" />
        <link rel="dns-prefetch" href="//fonts.googleapis.com" />
        <link rel="dns-prefetch" href="//fonts.gstatic.com" />

        {/* PWA preloads - only in production */}
        {process.env.NODE_ENV === 'production' && (
          <>
            <link rel="preload" href="/sw.js" as="script" />
            <link rel="preload" href="/offline.html" as="document" />
          </>
        )}
      </head>
      <body
        className={`${geistSans.variable} ${geistMono.variable} antialiased h-full`}
      >
        <ErrorBoundary>
          <HydrationSuppressor>
            <ThemeProvider>
              <LanguageProvider>
                <ClearDataModalProvider>
                  {children}
                  <AnalyticsProvider />
                  <ServiceWorkerRegistration />
                </ClearDataModalProvider>
              </LanguageProvider>
            </ThemeProvider>
          </HydrationSuppressor>
        </ErrorBoundary>
        <SchemaMarkup />
      </body>
    </html>
  );
}
