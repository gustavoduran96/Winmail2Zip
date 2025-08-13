//
//  LocalizationService.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import Foundation
import SwiftUI
import Combine

enum Language: String, CaseIterable, Identifiable {
    case english = "en"
    case spanish = "es"
    
    var id: String { rawValue }
    
    var displayName: String {
        switch self {
        case .english:
            return "English"
        case .spanish:
            return "Español"
        }
    }
    
    var flag: String {
        switch self {
        case .english:
            return "🇺🇸"
        case .spanish:
            return "🇪🇸"
        }
    }
}

class LocalizationService: ObservableObject {
    
    // MARK: - Properties
    @Published var currentLanguage: Language {
        didSet {
            UserDefaults.standard.set(currentLanguage.rawValue, forKey: AppConstants.UserDefaultsKeys.selectedLanguage)
            loadLocalizedStrings()
        }
    }
    
    private var localizedStrings: [String: String] = [:]
    private let userDefaults = UserDefaults.standard
    
    // MARK: - Initialization
    init() {
        // Cargar idioma guardado o usar el predeterminado
        let savedLanguage = userDefaults.string(forKey: AppConstants.UserDefaultsKeys.selectedLanguage) ?? AppConstants.defaultLanguage
        self.currentLanguage = Language(rawValue: savedLanguage) ?? .english
        
        loadLocalizedStrings()
    }
    
    // MARK: - Public Methods
    
    /// Obtiene una cadena localizada
    /// - Parameter key: Clave de la cadena
    /// - Returns: Cadena localizada o la clave si no se encuentra
    func localizedString(for key: String) -> String {
        return localizedStrings[key] ?? key
    }
    
    /// Cambia el idioma de la aplicación
    /// - Parameter language: Nuevo idioma
    func changeLanguage(to language: Language) {
        currentLanguage = language
    }
    
    /// Obtiene el idioma del sistema
    /// - Returns: Idioma del sistema o inglés por defecto
    func getSystemLanguage() -> Language {
        let preferredLanguage = Locale.preferredLanguages.first ?? "en"
        let languageCode = String(preferredLanguage.prefix(2))
        
        return Language(rawValue: languageCode) ?? .english
    }
    
    /// Aplica el idioma del sistema
    func applySystemLanguage() {
        let systemLanguage = getSystemLanguage()
        if systemLanguage != currentLanguage {
            changeLanguage(to: systemLanguage)
        }
    }
    
    // MARK: - Private Methods
    
    private func loadLocalizedStrings() {
        localizedStrings.removeAll()
        
        // Cargar strings del idioma actual
        let languageCode = currentLanguage.rawValue
        
        // Cargar desde archivo .strings si existe
        if let path = Bundle.main.path(forResource: languageCode, ofType: "lproj"),
           let bundle = Bundle(path: path) {
            loadStringsFromBundle(bundle)
        }
        
        // Cargar strings hardcodeados como fallback
        loadHardcodedStrings()
    }
    
    private func loadStringsFromBundle(_ bundle: Bundle) {
        // Intentar cargar Localizable.strings
        if let path = bundle.path(forResource: "Localizable", ofType: "strings") {
            let dictionary = NSDictionary(contentsOfFile: path) as? [String: String] ?? [:]
            localizedStrings.merge(dictionary) { _, new in new }
        }
    }
    
    private func loadHardcodedStrings() {
        let strings = getHardcodedStrings(for: currentLanguage)
        localizedStrings.merge(strings) { _, new in new }
    }
    
    private func getHardcodedStrings(for language: Language) -> [String: String] {
        switch language {
        case .english:
            return [
                "app_name": "Winmail2Zip",
                "app_description": "Convert winmail.dat files to ZIP",
                "select_file": "Select File",
                "convert": "Convert",
                "converting": "Converting...",
                "conversion_success": "Conversion successful!",
                "conversion_failed": "Conversion failed",
                "file_too_large": "File is too large",
                "unsupported_format": "Unsupported file format",
                "network_error": "Network error",
                "settings": "Settings",
                "language": "Language",
                "theme": "Theme",
                "light": "Light",
                "dark": "Dark",
                "auto": "Auto",
                "help": "Help",
                "privacy": "Privacy",
                "about": "About",
                "version": "Version",
                "cancel": "Cancel",
                "ok": "OK",
                "error": "Error",
                "success": "Success",
                "warning": "Warning",
                "info": "Information"
            ]
            
        case .spanish:
            return [
                "app_name": "Winmail2Zip",
                "app_description": "Convierte archivos winmail.dat a ZIP",
                "select_file": "Seleccionar Archivo",
                "convert": "Convertir",
                "converting": "Convirtiendo...",
                "conversion_success": "¡Conversión exitosa!",
                "conversion_failed": "La conversión falló",
                "file_too_large": "El archivo es demasiado grande",
                "unsupported_format": "Formato de archivo no soportado",
                "network_error": "Error de conexión",
                "settings": "Configuración",
                "language": "Idioma",
                "theme": "Tema",
                "light": "Claro",
                "dark": "Oscuro",
                "auto": "Automático",
                "help": "Ayuda",
                "privacy": "Privacidad",
                "about": "Acerca de",
                "version": "Versión",
                "cancel": "Cancelar",
                "ok": "Aceptar",
                "error": "Error",
                "success": "Éxito",
                "warning": "Advertencia",
                "info": "Información"
            ]
        }
    }
}

// MARK: - SwiftUI Extensions

extension View {
    /// Aplica localización a una vista
    /// - Parameter key: Clave de localización
    /// - Returns: Vista con texto localizado
    func localizedText(_ key: String) -> some View {
        let localizationService = LocalizationService()
        return Text(localizationService.localizedString(for: key))
    }
}

// MARK: - String Extensions

extension String {
    /// Obtiene la versión localizada de la cadena
    /// - Parameter key: Clave de localización
    /// - Returns: Cadena localizada
    static func localized(_ key: String) -> String {
        let localizationService = LocalizationService()
        return localizationService.localizedString(for: key)
    }
}
