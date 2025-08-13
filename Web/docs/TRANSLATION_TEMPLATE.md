# Translation Template

This document contains all the strings that need translation in the Winmail2ZIP application. The strings are organized by category and include descriptions for context.

## Language Configuration

The application supports the following languages:
- English (en) - Default
- Spanish (es)
- Chinese (zh)
- Hindi (hi)
- Arabic (ar) - RTL support
- Portuguese (pt)
- Bengali (bn)
- Russian (ru)
- Japanese (ja)
- German (de)

## Main Page Translations

### Core UI Elements
- `mainTitle`: "Winmail2ZIP" - Main application title
- `mainSubtitle`: "Convert winmail.dat to ZIP" - Main subtitle
- `dropFile`: "Drop your winmail.dat file here" - File drop zone text
- `orClickToBrowse`: "or click to browse" - Alternative upload method
- `supportsDatFiles`: "Supports .dat files from Microsoft Outlook" - File format support info

### Status Messages
- `readingFile`: "Reading file..." - File reading status
- `processingFile`: "Processing winmail.dat file..." - File processing status
- `successMessage`: "Successfully converted winmail.dat to ZIP file!" - Success confirmation
- `errorMessage`: "Failed to process winmail.dat file. Please check if the file is valid." - Error message

### File Information
- `attachments`: "attachment(s)" - Attachment count label
- `bytes`: "bytes" - File size unit
- `kilobytes`: "kilobytes" - File size unit
- `megabytes`: "megabytes" - File size unit
- `gigabytes`: "gigabytes" - File size unit

### Footer Information
- `footerDescription`: "Convert Microsoft Outlook winmail.dat files to ZIP archives" - App description
- `filesProcessedTemporarily`: "Files are processed temporarily and automatically deleted" - Privacy info
- `noFilesStored`: "No files are stored permanently on our servers" - Privacy info
- `processingInMemory`: "Processing happens in memory and temporary directories" - Privacy info
- `helpAndFaq`: "Help & FAQ" - Help link text
- `learnMore`: "Learn more about privacy & security →" - Privacy link text

### Cookie Management
- `cookieClearDataLink`: "Clear all data" - Clear data button text
- `cookieClearDataTooltip`: "Clear all analytics data and reset cookie preferences" - Tooltip text

## Privacy Page Translations

### Page Header
- `title`: "Privacy & Security" - Page title
- `backToHome`: "Back to Home" - Navigation link
- `backToConverter`: "← Back to Converter" - Navigation link

### File Processing Steps
- `howProcessed`: "How Your Files Are Processed" - Section title
- `step1.title`: "Temporary Upload" - Step 1 title
- `step1.description`: "Your winmail.dat file is uploaded to a temporary directory on our server" - Step 1 description
- `step2.title`: "Processing" - Step 2 title
- `step2.description`: "The file is processed using the tnef command-line tool to extract attachments" - Step 2 description
- `step3.title`: "ZIP Creation" - Step 3 title
- `step3.description`: "Extracted files are packaged into a ZIP file and sent to your browser" - Step 3 description
- `step4.title`: "Automatic Cleanup" - Step 4 title
- `step4.description`: "All temporary files are automatically deleted within seconds" - Step 4 description

### Privacy Commitments
- `whatWeDontDo`: "What We Don't Do" - Section title
- `dontStore`: "We don't store your files permanently" - Privacy commitment
- `dontAccess`: "We don't access or read the content of your files" - Privacy commitment
- `dontShare`: "We don't share your files with third parties" - Privacy commitment
- `dontUse`: "We don't use your files for any purpose other than conversion" - Privacy commitment

### Technical Security
- `technicalMeasures`: "Technical Security Measures" - Section title
- `fileProcessing`: "File Processing" - Subsection title
- `serverSecurity`: "Server Security" - Subsection title
- `isolatedDirectories`: "Files processed in isolated temporary directories" - Security feature
- `automaticCleanup`: "Automatic cleanup after processing" - Security feature
- `noPersistentStorage`: "No persistent storage of uploaded files" - Security feature
- `memoryProcessing`: "Processing happens in memory" - Security feature
- `httpsEncryption`: "HTTPS encryption for all transfers" - Security feature
- `tempPermissions`: "Temporary file permissions" - Security feature
- `autoDeletion`: "Automatic file deletion" - Security feature
- `noDatabaseStorage`: "No database storage of files" - Security feature

### Data Collection
- `dataCollection`: "Data Collection" - Section title
- `minimalData`: "We collect minimal data necessary for the service to function:" - Data policy
- `fileSize`: "File size and processing time (for performance monitoring)" - Data collected
- `attachmentCount`: "Number of attachments extracted" - Data collected
- `errorLogs`: "Error logs (if processing fails)" - Data collected
- `noPersonalInfo`: "No personal information or file content" - Data policy

### Analytics and Tracking
- `analyticsAndTracking`: "Analytics and Tracking" - Section title
- `googleAnalytics`: "Google Analytics" - Analytics service
- `googleAnalyticsDesc`: "We use Google Analytics to understand how our service is used" - Analytics description
- `anonymizedData`: "Data is anonymized and aggregated" - Analytics feature
- `noPersonalTracking`: "No personal tracking or identification" - Analytics feature
- `dataRetention26Months`: "Data retention: 26 months maximum" - Analytics feature
- `canBeDisabled`: "Can be disabled by users" - Analytics feature

- `vercelAnalytics`: "Vercel Analytics" - Analytics service
- `vercelAnalyticsDesc`: "Performance and error monitoring for service improvement" - Analytics description
- `performanceMetrics`: "Page load times and performance metrics" - Analytics feature
- `errorTracking`: "Error tracking and debugging information" - Analytics feature
- `noPersonalData`: "No personal data collected" - Analytics feature
- `automaticCollection`: "Automatic collection for service monitoring" - Analytics feature

- `vercelSpeedInsights`: "Vercel Speed Insights" - Analytics service
- `vercelSpeedInsightsDesc`: "Real-time performance monitoring and optimization" - Analytics description
- `pageLoadTimes`: "Page load times and user experience metrics" - Analytics feature
- `userExperienceMetrics`: "User experience and interaction metrics" - Analytics feature
- `anonymizedPerformance`: "Performance data is anonymized" - Analytics feature
- `noUserIdentification`: "No individual user identification" - Analytics feature

### PWA and Offline Privacy
- `pwaAndOfflinePrivacy`: "PWA and Offline Privacy" - Section title
- `pwaDataHandling`: "PWA Data Handling" - Subsection title
- `pwaDataHandlingDesc`: "Progressive Web App features use local browser storage:" - PWA description
- `pwaLocalStorage`: "Local storage for app preferences" - PWA feature
- `pwaCacheStorage`: "Cache storage for offline content" - PWA feature
- `pwaIndexedDB`: "IndexedDB for offline data" - PWA feature
- `pwaServiceWorker`: "Service worker for offline functionality" - PWA feature

- `offlineDataPrivacy`: "Offline Data Privacy" - Subsection title
- `offlineDataPrivacyDesc`: "When using the app offline:" - Offline description
- `offlineNoFileStorage`: "No file storage or processing" - Offline feature
- `offlineNoDataCollection`: "No data collection or analytics" - Offline feature
- `offlineLocalOnly`: "All data remains local to your device" - Offline feature
- `offlineUserControl`: "Full user control over local data" - Offline feature

- `pwaPermissions`: "PWA Permissions" - Subsection title
- `pwaPermissionsDesc`: "The app may request these permissions:" - Permissions description
- `pwaNotifications`: "Notifications for app updates" - Permission type
- `pwaBackgroundSync`: "Background sync for offline functionality" - Permission type
- `pwaOfflineAccess`: "Offline access to app features" - Permission type
- `pwaInstallPrompt`: "Install prompt for home screen addition" - Permission type

- `pwaImportantNote`: "Important Note" - Warning title
- `pwaImportantNoteDesc`: "PWA features are optional and can be disabled in your browser settings. All data remains under your control." - Warning description

### Open Source
- `openSource`: "Open Source" - Section title
- `openSourceDesc`: "This application is open source, which means you can:" - Open source description
- `reviewCode`: "Review the source code to verify our claims" - Open source benefit
- `runOwnServer`: "Run the application on your own server" - Open source benefit
- `modifyCode`: "Modify the code for your needs" - Open source benefit
- `contribute`: "Contribute improvements" - Open source benefit

## Help Page Translations

### Page Header
- `helpTitle`: "Help & FAQ" - Page title
- `helpSubtitle`: "Everything you need to know about Winmail2ZIP" - Page subtitle

### What is Winmail.dat
- `whatIsWinmail`: "What is a winmail.dat file?" - Section title
- `whatIsWinmailDesc`: "A winmail.dat file is a Transport Neutral Encapsulation Format (TNEF) file created by Microsoft Outlook when sending emails with attachments. When Outlook sends an email with attachments, it sometimes packages them in this proprietary format, which can be difficult to open without Outlook." - File format explanation
- `whatIsWinmailDesc2`: "Winmail2ZIP converts these files back to their original format, making it easy to access your email attachments without needing Microsoft Outlook." - Conversion explanation

### Advanced Technology
- `advancedTechnology`: "Advanced Decoding Technology" - Section title
- `advancedTechnologyDesc`: "Winmail2ZIP uses cutting-edge technology to handle various file formats and ensure reliable extraction of your email attachments." - Technology description

- `universalDecoder`: "Universal Decoder" - Feature title
- `detectsFileTypes`: "Automatically detects file types by signatures" - Feature description
- `handlesMultipleFormats`: "Handles multiple container formats" - Feature description
- `robustExtraction`: "Robust extraction even from corrupted files" - Feature description

- `tnefSupport`: "TNEF Support" - Feature title
- `standardTnef`: "Full TNEF (Transport Neutral Encapsulation Format) support" - Feature description
- `outlookCompatibility`: "Complete Microsoft Outlook compatibility" - Feature description
- `attachmentExtraction`: "Reliable attachment extraction" - Feature description

### How to Use
- `howToUse`: "How to use Winmail2ZIP" - Section title
- `step1Title`: "Upload File" - Step 1 title
- `step1Desc`: "Drag and drop your winmail.dat file onto the upload area or click to browse and select the file from your computer." - Step 1 description
- `step2Title`: "Process" - Step 2 title
- `step2Desc`: "The file will be automatically processed and converted to ZIP format. This usually takes just a few seconds." - Step 2 description
- `step3Title`: "Download" - Step 3 title
- `step3Desc`: "Once processing is complete, the ZIP file will be automatically downloaded to your device with all the extracted attachments." - Step 3 description

### FAQ
- `faqTitle`: "Frequently Asked Questions" - Section title
- `faqFree`: "Is Winmail2ZIP free to use?" - FAQ question
- `faqFreeAnswer`: "Yes, Winmail2ZIP is completely free to use. No registration, payment, or subscription is required." - FAQ answer
- `faqSecure`: "Are my files secure?" - FAQ question
- `faqSecureAnswer`: "Yes, your files are processed securely. Files are processed temporarily in memory and automatically deleted after conversion. We do not store, access, or share your file contents with anyone." - FAQ answer
- `faqFormats`: "What file formats are supported?" - FAQ question
- `faqFormatsAnswer`: "Winmail2ZIP supports Microsoft Outlook winmail.dat files. The extracted attachments maintain their original formats." - FAQ answer
- `faqSoftware`: "Do I need special software?" - FAQ question
- `faqSoftwareAnswer`: "No, you only need a web browser. Winmail2ZIP works entirely in your browser and doesn't require any software installation." - FAQ answer

### PWA Features
- `pwaFeaturesTitle`: "Progressive Web App Features" - Section title
- `pwaFeaturesDesc`: "Winmail2ZIP can be installed as a Progressive Web App (PWA) for enhanced functionality." - PWA description

- `pwaOnlineFeatures`: "Online Features" - Feature category
- `pwaFileConversion`: "Full file conversion capabilities" - Feature
- `pwaRealTimeProcessing`: "Real-time file processing" - Feature
- `pwaServerCommunication`: "Server communication for processing" - Feature

- `pwaOfflineFeatures`: "Offline Features" - Feature category
- `pwaOfflineNavigation`: "Navigate through help and privacy pages" - Feature
- `pwaOfflineDocumentation`: "Access help documentation" - Feature
- `pwaOfflineFileConversion`: "Basic file information display" - Feature

- `pwaInstallationTitle`: "Installation Instructions" - Installation title
- `pwaInstallationDesc`: "To install Winmail2ZIP as a PWA:" - Installation description
- `pwaInstallationDesktop`: "Click the install button in your browser's address bar or use the browser menu" - Desktop installation
- `pwaInstallationMobile`: "Use the 'Add to Home Screen' option in your browser's share menu" - Mobile installation

### PWA FAQ
- `pwaFaqTitle`: "PWA Frequently Asked Questions" - PWA FAQ title
- `pwaFaqOffline`: "Can I convert files offline?" - PWA FAQ question
- `pwaFaqOfflineAnswer`: "No, file conversion requires an internet connection. However, you can browse help and privacy information offline." - PWA FAQ answer
- `pwaFaqInstallation`: "How do I install the PWA?" - PWA FAQ question
- `pwaFaqInstallationAnswer`: "Use your browser's install prompt or add to home screen option. The exact method varies by browser and device." - PWA FAQ answer
- `pwaFaqUpdates`: "How do I get updates?" - PWA FAQ question
- `pwaFaqUpdatesAnswer`: "PWA updates are automatic and happen in the background when you use the app." - PWA FAQ answer
- `pwaFaqCompatibility`: "Is it compatible with all browsers?" - PWA FAQ question
- `pwaFaqCompatibilityAnswer`: "PWA features work best in modern browsers like Chrome, Firefox, Safari, and Edge. Some features may not be available in older browsers." - PWA FAQ answer

### Troubleshooting
- `troubleshooting`: "Troubleshooting" - Section title
- `troubleUpload`: "File won't upload" - Problem title
- `troubleUploadDesc`: "Make sure you're using a .dat file and your internet connection is stable. Try refreshing the page if the issue persists." - Problem solution
- `troubleSlow`: "Processing is slow" - Problem title
- `troubleSlowDesc`: "Large files may take longer to process. Please be patient and don't close the browser tab during processing." - Problem solution
- `troubleDownload`: "Can't download the ZIP file" - Problem title
- `troubleDownloadDesc`: "Check your browser's download settings and ensure you have sufficient disk space. Try using a different browser if the issue persists." - Problem solution

## Cookie Banner Translations

### Core Cookie Text
- `cookieTitle`: "We use cookies to enhance your experience" - Cookie banner title
- `cookieDescription`: "This website uses cookies to analyze traffic and improve your experience. By continuing to use this site, you consent to our use of cookies." - Cookie description
- `cookieAnalytics`: "Analytics cookies help us understand how visitors interact with our website by collecting and reporting information anonymously." - Analytics cookies description
- `cookieEssential`: "Essential cookies are necessary for the website to function properly and cannot be disabled." - Essential cookies description
- `cookieDataRetention`: "Data retention: Analytics data is kept for a maximum of 26 months and can be disabled at any time." - Data retention information

### Cookie Actions
- `cookieAccept`: "Accept All" - Accept cookies button
- `cookieReject`: "Reject All" - Reject cookies button
- `cookieManagePreferences`: "Manage Preferences" - Manage preferences button
- `cookieHideDetails`: "Hide Details" - Hide details button
- `cookieShowDetailsTooltip`: "Show or hide detailed information about cookies" - Tooltip text

### Cookie Management
- `cookieClearData`: "Clear all data" - Clear data button

## Clear Data Modal Translations

### Modal Header
- `cookieClearDataConfirmTitle`: "Confirm Data Deletion" - Modal title
- `cookieClearDataConfirmMessage`: "Are you sure you want to clear all data? This action will:" - Confirmation message

### Data Deletion Actions
- `cookieClearDataAnalytics`: "Remove all Google Analytics data" - Analytics deletion
- `cookieClearDataPreferences`: "Reset your cookie preferences" - Preferences reset
- `cookieClearDataLocalStorage`: "Clear browser local storage" - Local storage clearing
- `cookieClearDataBanner`: "Show the cookie banner again" - Banner reset

### Warnings and Actions
- `cookieClearDataWarning`: "Note:" - Warning prefix
- `cookieClearDataWarningText`: "This action cannot be undone." - Warning message
- `cookieClearDataCancel`: "Cancel" - Cancel button
- `cookieClearDataConfirm`: "Yes, clear everything" - Confirm button

## Flag Icon Translations

### Language Labels
- `flagOf`: "Flag of" - Flag accessibility label prefix

## Usage Instructions

1. **Copy this template** to create translation files for each supported language
2. **Replace English text** with appropriate translations
3. **Maintain the same structure** and key names
4. **Test translations** in the application to ensure proper display
5. **Consider cultural context** for idiomatic expressions
6. **Verify RTL support** for Arabic language (right-to-left text direction)

## Notes

- All translation keys are case-sensitive
- Nested keys use dot notation (e.g., `step1.title`)
- Some strings have fallback values in the code
- RTL languages (Arabic) are automatically detected and handled
- Language selection is persisted in localStorage
- Browser language detection is used as a fallback
