'use client';

import { useEffect, useState } from 'react';

export function ServiceWorkerRegistration() {
  const [isUpdateAvailable, setIsUpdateAvailable] = useState(false);

  useEffect(() => {
    // Only register service worker in production
    if (process.env.NODE_ENV === 'production' && 'serviceWorker' in navigator) {
      // Register service worker
      navigator.serviceWorker
        .register('/sw.js')
        .then((registration) => {

          // Check for updates
          registration.addEventListener('updatefound', () => {
            const newWorker = registration.installing;
            if (newWorker) {
              newWorker.addEventListener('statechange', () => {
                if (newWorker.state === 'installed' && navigator.serviceWorker.controller) {
                  setIsUpdateAvailable(true);
                }
              });
            }
          });

          // Handle service worker updates
          let refreshing = false;
          navigator.serviceWorker.addEventListener('controllerchange', () => {
            if (!refreshing) {
              refreshing = true;
              window.location.reload();
            }
          });
        })
        .catch((_error) => {
        });
    }
  }, []);

  const handleUpdate = () => {
    if (process.env.NODE_ENV === 'production' && 'serviceWorker' in navigator) {
      navigator.serviceWorker.ready.then((registration) => {
        registration.waiting?.postMessage({ type: 'SKIP_WAITING' });
      });
    }
  };

  // Don't render anything if no service worker support or in development
  if (typeof window === 'undefined' || !('serviceWorker' in navigator) || process.env.NODE_ENV === 'development') {
    return null;
  }

  return (
    <>
      {/* Update notification */}
      {isUpdateAvailable && (
        <div className="fixed top-4 right-4 z-50 bg-blue-500 text-white px-4 py-2 rounded-lg shadow-lg">
          <div className="flex items-center space-x-2">
            <span>🔄 New version available</span>
            <button
              onClick={handleUpdate}
              className="bg-white text-blue-500 px-2 py-1 rounded text-sm hover:bg-gray-100"
            >
              Update
            </button>
          </div>
        </div>
      )}
    </>
  );
}
