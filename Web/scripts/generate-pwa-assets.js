#!/usr/bin/env node

/**
 * Generate PWA assets for Winmail2ZIP
 * This script creates optimized icons and assets for PWA
 */

const fs = require('fs');
const path = require('path');


// Ensure scripts directory exists
const scriptsDir = path.join(__dirname);
if (!fs.existsSync(scriptsDir)) {
  fs.mkdirSync(scriptsDir, { recursive: true });
}

// PWA assets configuration
const pwaAssets = {
  icons: [
    { size: 16, name: 'icon-16.png' },
    { size: 32, name: 'icon-32.png' },
    { size: 48, name: 'icon-48.png' },
    { size: 72, name: 'icon-72.png' },
    { size: 96, name: 'icon-96.png' },
    { size: 128, name: 'icon-128.png' },
    { size: 144, name: 'icon-144.png' },
    { size: 152, name: 'icon-152.png' },
    { size: 192, name: 'icon-192.png' },
    { size: 384, name: 'icon-384.png' },
    { size: 512, name: 'icon-512.png' }
  ],
  splashScreens: [
    { width: 320, height: 568, ratio: 2, name: 'splash-320x568.png' },
    { width: 375, height: 667, ratio: 2, name: 'splash-375x667.png' },
    { width: 414, height: 736, ratio: 3, name: 'splash-414x736.png' },
    { width: 768, height: 1024, ratio: 2, name: 'splash-768x1024.png' },
    { width: 1024, height: 1366, ratio: 2, name: 'splash-1024x1366.png' }
  ]
};

// Generate manifest.json with all icon sizes
function generateManifest() {
  const manifestPath = path.join(__dirname, '..', 'public', 'manifest.json');

  if (fs.existsSync(manifestPath)) {
    const manifest = JSON.parse(fs.readFileSync(manifestPath, 'utf8'));

    // Add all icon sizes
    manifest.icons = pwaAssets.icons.map(icon => ({
      src: `/${icon.name}`,
      sizes: `${icon.size}x${icon.size}`,
      type: 'image/png',
      purpose: icon.size >= 192 ? 'any maskable' : 'any'
    }));

    // Add splash screens
    manifest.splash_screens = pwaAssets.splashScreens.map(splash => ({
      src: `/${splash.name}`,
      sizes: `${splash.width}x${splash.height}`,
      type: 'image/png'
    }));

    // Write updated manifest
    fs.writeFileSync(manifestPath, JSON.stringify(manifest, null, 2));
  }
}

// Generate HTML meta tags for PWA
function generatePWAMetaTags() {
  const metaTagsPath = path.join(__dirname, '..', 'src', 'components', 'PWAMetaTags.tsx');

  const metaTagsContent = `// Auto-generated PWA meta tags
export const PWAMetaTags = () => {
  return (
    <>
      {/* PWA Meta Tags */}
      <meta name="mobile-web-app-capable" content="yes" />
      <meta name="apple-mobile-web-app-capable" content="yes" />
      <meta name="apple-mobile-web-app-status-bar-style" content="default" />
      <meta name="apple-mobile-web-app-title" content="Winmail2ZIP" />
      <meta name="application-name" content="Winmail2ZIP" />
      
      {/* Apple Touch Icons */}
      ${pwaAssets.icons.map(icon =>
        `<link rel="apple-touch-icon" sizes="${icon.size}x${icon.size}" href="/${icon.name}" />`
      ).join('\n      ')}
      
      {/* PWA Icons */}
      ${pwaAssets.icons.map(icon =>
        `<link rel="icon" type="image/png" sizes="${icon.size}x${icon.size}" href="/${icon.name}" />`
      ).join('\n      ')}
      
      {/* Splash Screens */}
      ${pwaAssets.splashScreens.map(splash =>
        `<link rel="apple-touch-startup-image" media="screen and (device-width: ${splash.width}px) and (device-height: ${splash.height}px) and (-webkit-device-pixel-ratio: ${splash.ratio})" href="/${splash.name}" />`
      ).join('\n      ')}
    </>
  );
};
`;

  fs.writeFileSync(metaTagsPath, metaTagsContent);
}

// Generate service worker configuration
function generateServiceWorkerConfig() {
  const swConfigPath = path.join(__dirname, '..', 'public', 'sw-config.js');

  const swConfigContent = `// Service Worker Configuration
const SW_CONFIG = {
  version: '1.0.0',
  cacheNames: {
    static: 'winmail2zip-static-v1.0.0',
    dynamic: 'winmail2zip-dynamic-v1.0.0'
  },
  staticFiles: [
    '/',
    '/help',
    '/privacy',
    '/offline.html',
    '/manifest.json',
    '/robots.txt',
    '/sitemap.xml',
    '/browserconfig.xml',
    ${pwaAssets.icons.map(icon => `'/${icon.name}'`).join(',\n    ')}
  ],
  dynamicFiles: [
    '/api/convert',
    '/api/health'
  ],
  offlinePage: '/offline.html',
  maxCacheAge: 7 * 24 * 60 * 60 * 1000, // 7 days
  maxCacheSize: 50 * 1024 * 1024 // 50MB
};

export default SW_CONFIG;
`;

  fs.writeFileSync(swConfigPath, swConfigContent);
}

// Generate PWA installation guide
function generatePWAInstallGuide() {
  const guidePath = path.join(__dirname, '..', 'docs', 'PWA_INSTALLATION.md');

  const guideContent = `# PWA Installation Guide

## Installing Winmail2ZIP as a PWA

### Desktop (Chrome, Edge, Firefox)
1. Visit https://winmail2ZIP.com
2. Click the install icon in the address bar
3. Click "Install" to add to desktop
4. The app will now work like a native application

### Mobile (Android)
1. Open Chrome and visit https://winmail2ZIP.com
2. Tap the menu (⋮) and select "Add to Home screen"
3. Tap "Add" to install the PWA
4. The app will appear on your home screen

### Mobile (iOS)
1. Open Safari and visit https://winmail2ZIP.com
2. Tap the share button and select "Add to Home Screen"
3. Tap "Add" to install the PWA
4. The app will appear on your home screen

## PWA Features

- **Offline Support**: Works without internet connection
- **App-like Experience**: Full-screen, no browser UI
- **Fast Loading**: Cached resources for instant access
- **Push Notifications**: Get updates about new features
- **Background Sync**: Continue working offline

## Supported Browsers

- Chrome 67+
- Edge 79+
- Firefox 67+
- Safari 11.1+
- Opera 54+

## Troubleshooting

If the PWA doesn't install:
1. Ensure you're using a supported browser
2. Check that HTTPS is enabled
3. Clear browser cache and try again
4. Make sure the service worker is registered

## Development

To test PWA features in development:
1. Run \`npm run dev\`
2. Open Chrome DevTools
3. Go to Application > Service Workers
4. Check "Update on reload" for testing
`;

  fs.writeFileSync(guidePath, guideContent);
}

// Main execution
try {
  generateManifest();
  generatePWAMetaTags();
  generateServiceWorkerConfig();
  generatePWAInstallGuide();


} catch (error) {
  process.exit(1);
}
