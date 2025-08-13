export type Language = 'en' | 'es' | 'zh' | 'hi' | 'ar' | 'pt' | 'bn' | 'ru' | 'ja' | 'de';

export interface LanguageInfo {
  name: string;
  native: string;
}

export interface Translations {
  // Main page translations
  mainTitle: string;
  mainSubtitle: string;
  dropFile: string;
  orClickToBrowse: string;
  supportsDatFiles: string;
  readingFile: string;
  processingFile: string;
  successMessage: string;
  errorMessage: string;
  attachments: string;
  footerDescription: string;
  filesProcessedTemporarily: string;
  noFilesStored: string;
  processingInMemory: string;
  helpAndFaq: string;
  learnMore: string;
  cookieClearDataLink: string;
  cookieClearDataTooltip: string;

  // File size units
  bytes: string;
  kilobytes: string;
  megabytes: string;
  gigabytes: string;

  // Privacy page translations
  title: string;
  backToHome: string;
  backToConverter: string;
  howProcessed: string;
  step1: {
    title: string;
    description: string;
  };
  step2: {
    title: string;
    description: string;
  };
  step3: {
    title: string;
    description: string;
  };
  step4: {
    title: string;
    description: string;
  };
  whatWeDontDo: string;
  dontStore: string;
  dontAccess: string;
  dontShare: string;
  dontUse: string;
  technicalMeasures: string;
  fileProcessing: string;
  serverSecurity: string;
  isolatedDirectories: string;
  automaticCleanup: string;
  noPersistentStorage: string;
  memoryProcessing: string;
  httpsEncryption: string;
  tempPermissions: string;
  autoDeletion: string;
  noDatabaseStorage: string;
  dataCollection: string;
  minimalData: string;
  fileSize: string;
  attachmentCount: string;
  errorLogs: string;
  noPersonalInfo: string;
  analyticsAndTracking: string;
  googleAnalytics: string;
  googleAnalyticsDesc: string;
  anonymizedData: string;
  noPersonalTracking: string;
  dataRetention26Months: string;
  canBeDisabled: string;
  vercelAnalytics: string;
  vercelAnalyticsDesc: string;
  performanceMetrics: string;
  errorTracking: string;
  noPersonalData: string;
  automaticCollection: string;
  vercelSpeedInsights: string;
  vercelSpeedInsightsDesc: string;
  pageLoadTimes: string;
  userExperienceMetrics: string;
  anonymizedPerformance: string;
  noUserIdentification: string;
  pwaAndOfflinePrivacy: string;
  pwaDataHandling: string;
  pwaDataHandlingDesc: string;
  pwaLocalStorage: string;
  pwaCacheStorage: string;
  pwaIndexedDB: string;
  pwaServiceWorker: string;
  offlineDataPrivacy: string;
  offlineDataPrivacyDesc: string;
  offlineNoFileStorage: string;
  offlineNoDataCollection: string;
  offlineLocalOnly: string;
  offlineUserControl: string;
  pwaPermissions: string;
  pwaPermissionsDesc: string;
  pwaNotifications: string;
  pwaBackgroundSync: string;
  pwaOfflineAccess: string;
  pwaInstallPrompt: string;
  pwaImportantNote: string;
  pwaImportantNoteDesc: string;
  openSource: string;
  openSourceDesc: string;
  reviewCode: string;
  runOwnServer: string;
  modifyCode: string;
  contribute: string;

  // Help page translations
  helpTitle: string;
  helpSubtitle: string;
  whatIsWinmail: string;
  whatIsWinmailDesc: string;
  whatIsWinmailDesc2: string;
  advancedTechnology: string;
  advancedTechnologyDesc: string;
  universalDecoder: string;
  detectsFileTypes: string;
  handlesMultipleFormats: string;
  robustExtraction: string;
  tnefSupport: string;
  standardTnef: string;
  outlookCompatibility: string;
  attachmentExtraction: string;
  howToUse: string;
  step1Title: string;
  step1Desc: string;
  step2Title: string;
  step2Desc: string;
  step3Title: string;
  step3Desc: string;
  faqTitle: string;
  faqFree: string;
  faqFreeAnswer: string;
  faqSecure: string;
  faqSecureAnswer: string;
  faqFormats: string;
  faqFormatsAnswer: string;
  faqSoftware: string;
  faqSoftwareAnswer: string;
  pwaFeaturesTitle: string;
  pwaFeaturesDesc: string;
  pwaOnlineFeatures: string;
  pwaFileConversion: string;
  pwaRealTimeProcessing: string;
  pwaServerCommunication: string;
  pwaOfflineFeatures: string;
  pwaOfflineNavigation: string;
  pwaOfflineDocumentation: string;
  pwaOfflineFileConversion: string;
  pwaInstallationTitle: string;
  pwaInstallationDesc: string;
  pwaInstallationDesktop: string;
  pwaInstallationMobile: string;
  pwaFaqTitle: string;
  pwaFaqOffline: string;
  pwaFaqOfflineAnswer: string;
  pwaFaqInstallation: string;
  pwaFaqInstallationAnswer: string;
  pwaFaqUpdates: string;
  pwaFaqUpdatesAnswer: string;
  pwaFaqCompatibility: string;
  pwaFaqCompatibilityAnswer: string;
  troubleshooting: string;
  troubleUpload: string;
  troubleUploadDesc: string;
  troubleSlow: string;
  troubleSlowDesc: string;
  troubleDownload: string;
  troubleDownloadDesc: string;

  // Cookie banner translations
  cookieTitle: string;
  cookieDescription: string;
  cookieAnalytics: string;
  cookieEssential: string;
  cookieDataRetention: string;
  cookieAccept: string;
  cookieReject: string;
  cookieManagePreferences: string;
  cookieHideDetails: string;
  cookieShowDetailsTooltip: string;
  cookieClearData: string;

  // Clear data modal translations
  cookieClearDataConfirmTitle: string;
  cookieClearDataConfirmMessage: string;
  cookieClearDataAnalytics: string;
  cookieClearDataPreferences: string;
  cookieClearDataLocalStorage: string;
  cookieClearDataBanner: string;
  cookieClearDataWarning: string;
  cookieClearDataWarningText: string;
  cookieClearDataCancel: string;
  cookieClearDataConfirm: string;

  // Flag icon translations
  flagOf: string;
}
