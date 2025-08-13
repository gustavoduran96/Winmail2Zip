//
//  SettingsViewModel.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import Foundation
import SwiftUI
import Combine

enum Theme: String, CaseIterable, Identifiable {
    case light = "light"
    case dark = "dark"
    case auto = "auto"
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .light:
            return "Claro"
        case .dark:
            return "Oscuro"
        case .auto:
            return "Automático"
        }
    }
    
    var icon: String {
        switch self {
        case .light:
            return "sun.max.fill"
        case .dark:
            return "moon.fill"
        case .auto:
            return "gear"
        }
    }
}

@MainActor
class SettingsViewModel: ObservableObject {
    
    // MARK: - Published Properties
    @Published var selectedLanguage: Language
    @Published var selectedTheme: Theme
    @Published var showFileSizeWarning: Bool = true
    @Published var autoCleanupTempFiles: Bool = true
    @Published var showConversionHistory: Bool = true
    
    // MARK: - Private Properties
    private let userDefaults = UserDefaults.standard
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Initialization
    init() {
        // Cargar configuraciones guardadas
        let savedLanguage = userDefaults.string(forKey: AppConstants.UserDefaultsKeys.selectedLanguage) ?? AppConstants.defaultLanguage
        self.selectedLanguage = Language(rawValue: savedLanguage) ?? .english
        
        let savedTheme = userDefaults.string(forKey: AppConstants.UserDefaultsKeys.isDarkMode) ?? "auto"
        self.selectedTheme = Theme(rawValue: savedTheme) ?? .auto
        
        self.showFileSizeWarning = userDefaults.bool(forKey: "showFileSizeWarning")
        self.autoCleanupTempFiles = userDefaults.bool(forKey: "autoCleanupTempFiles")
        self.showConversionHistory = userDefaults.bool(forKey: "showConversionHistory")
        
        // Configurar observadores para cambios
        setupObservers()
    }
    
    // MARK: - Public Methods
    
    /// Cambia el idioma de la aplicación
    /// - Parameter language: Nuevo idioma
    func changeLanguage(to language: Language) {
        selectedLanguage = language
        userDefaults.set(language.rawValue, forKey: AppConstants.UserDefaultsKeys.selectedLanguage)
        
        // Notificar cambio de idioma
        NotificationCenter.default.post(
            name: NSNotification.Name("LanguageChanged"),
            object: language
        )
    }
    
    /// Cambia el tema de la aplicación
    /// - Parameter theme: Nuevo tema
    func changeTheme(to theme: Theme) {
        selectedTheme = theme
        userDefaults.set(theme.rawValue, forKey: AppConstants.UserDefaultsKeys.isDarkMode)
        
        // Aplicar tema
        applyTheme(theme)
    }
    
    /// Cambia la configuración de advertencia de tamaño de archivo
    /// - Parameter show: Mostrar o no la advertencia
    func setFileSizeWarning(_ show: Bool) {
        showFileSizeWarning = show
        userDefaults.set(show, forKey: "showFileSizeWarning")
    }
    
    /// Cambia la configuración de limpieza automática
    /// - Parameter auto: Limpiar automáticamente o no
    func setAutoCleanup(_ auto: Bool) {
        autoCleanupTempFiles = auto
        userDefaults.set(auto, forKey: "autoCleanupTempFiles")
    }
    
    /// Cambia la configuración de mostrar historial
    /// - Parameter show: Mostrar o no el historial
    func setShowConversionHistory(_ show: Bool) {
        showConversionHistory = show
        userDefaults.set(show, forKey: "showConversionHistory")
    }
    
    /// Aplica el idioma del sistema
    func applySystemLanguage() {
        let systemLanguage = getSystemLanguage()
        if systemLanguage != selectedLanguage {
            changeLanguage(to: systemLanguage)
        }
    }
    
    /// Aplica el tema del sistema
    func applySystemTheme() {
        if selectedTheme == .auto {
            let systemTheme = getSystemTheme()
            applyTheme(systemTheme)
        }
    }
    
    /// Restaura las configuraciones por defecto
    func resetToDefaults() {
        selectedLanguage = .english
        selectedTheme = .auto
        showFileSizeWarning = true
        autoCleanupTempFiles = true
        showConversionHistory = true
        
        // Guardar en UserDefaults
        userDefaults.set(selectedLanguage.rawValue, forKey: AppConstants.UserDefaultsKeys.selectedLanguage)
        userDefaults.set(selectedTheme.rawValue, forKey: AppConstants.UserDefaultsKeys.isDarkMode)
        userDefaults.set(showFileSizeWarning, forKey: "showFileSizeWarning")
        userDefaults.set(autoCleanupTempFiles, forKey: "autoCleanupTempFiles")
        userDefaults.set(showConversionHistory, forKey: "showConversionHistory")
        
        // Aplicar configuraciones
        applyTheme(.auto)
        NotificationCenter.default.post(
            name: NSNotification.Name("LanguageChanged"),
            object: selectedLanguage
        )
    }
    
    /// Obtiene información de la aplicación
    func getAppInfo() -> [String: String] {
        return [
            "Nombre": AppConstants.appName,
            "Versión": AppConstants.appVersion,
            "Build": AppConstants.appBuild,
            "Plataforma": getPlatformInfo(),
            "Idioma": selectedLanguage.displayName,
            "Tema": selectedTheme.displayName
        ]
    }
    
    // MARK: - Private Methods
    
    private func setupObservers() {
        // Observar cambios en el idioma del sistema
        NotificationCenter.default.publisher(for: NSLocale.currentLocaleDidChangeNotification)
            .sink { [weak self] _ in
                self?.applySystemLanguage()
            }
            .store(in: &cancellables)
        
        // Observar cambios en el tema del sistema
        NotificationCenter.default.publisher(for: NSNotification.Name("SystemThemeChanged"))
            .sink { [weak self] _ in
                self?.applySystemTheme()
            }
            .store(in: &cancellables)
    }
    
    private func getSystemLanguage() -> Language {
        let preferredLanguage = Locale.preferredLanguages.first ?? "en"
        let languageCode = String(preferredLanguage.prefix(2))
        return Language(rawValue: languageCode) ?? .english
    }
    
    private func getSystemTheme() -> Theme {
        #if os(iOS) || os(visionOS)
        let userInterfaceStyle = UIScreen.main.traitCollection.userInterfaceStyle
        switch userInterfaceStyle {
        case .dark:
            return .dark
        case .light:
            return .light
        default:
            return .auto
        }
        #elseif os(macOS)
        let appearance = NSApp.effectiveAppearance
        if appearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua {
            return .dark
        } else {
            return .light
        }
        #else
        return .auto
        #endif
    }
    
    private func applyTheme(_ theme: Theme) {
        #if os(iOS) || os(visionOS)
        let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene
        windowScene?.windows.forEach { window in
            switch theme {
            case .light:
                window.overrideUserInterfaceStyle = .light
            case .dark:
                window.overrideUserInterfaceStyle = .dark
            case .auto:
                window.overrideUserInterfaceStyle = .unspecified
            }
        }
        #elseif os(macOS)
        switch theme {
        case .light:
            NSApp.appearance = NSAppearance(named: .aqua)
        case .dark:
            NSApp.appearance = NSAppearance(named: .darkAqua)
        case .auto:
            NSApp.appearance = nil
        }
        #endif
    }
    
    private func getPlatformInfo() -> String {
        #if os(iOS)
        return "iOS \(UIDevice.current.systemVersion)"
        #elseif os(visionOS)
        return "visionOS"
        #elseif os(macOS)
        let version = ProcessInfo.processInfo.operatingSystemVersion
        return "macOS \(version.majorVersion).\(version.minorVersion).\(version.patchVersion)"
        #else
        return "Desconocida"
        #endif
    }
    
    deinit {
        cancellables.forEach { $0.cancel() }
    }
}

// MARK: - Extensions

extension SettingsViewModel {
    
    /// Indica si el tema actual es claro
    var isLightTheme: Bool {
        if selectedTheme == .auto {
            return getSystemTheme() == .light
        }
        return selectedTheme == .light
    }
    
    /// Indica si el tema actual es oscuro
    var isDarkTheme: Bool {
        if selectedTheme == .auto {
            return getSystemTheme() == .dark
        }
        return selectedTheme == .dark
    }
    
    /// Indica si se debe mostrar la advertencia de tamaño
    var shouldShowFileSizeWarning: Bool {
        return showFileSizeWarning
    }
    
    /// Indica si se debe limpiar automáticamente
    var shouldAutoCleanup: Bool {
        return autoCleanupTempFiles
    }
    
    /// Indica si se debe mostrar el historial
    var shouldShowHistory: Bool {
        return showConversionHistory
    }
}
