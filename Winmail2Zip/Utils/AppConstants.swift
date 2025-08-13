//
//  AppConstants.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import Foundation

struct AppConstants {
    
    // MARK: - API Configuration
    static let baseURL = "https://winmail2zip.vercel.app"
    static let convertEndpoint = "/api/convert"
    static let apiTimeout: TimeInterval = 30.0
    
    // MARK: - File Extensions
    static let supportedExtensions = ["dat"]
    static let outputExtension = "zip"
    
    // MARK: - UI Constants
    static let maxFileSize: Int64 = 100 * 1024 * 1024 // 100MB
    static let supportedLanguages = ["en", "es"]
    static let defaultLanguage = "en"
    
    // MARK: - App Information
    static let appName = "Winmail2Zip"
    static let appVersion = "1.0.0"
    static let appBuild = "1"
    
    // MARK: - User Defaults Keys
    struct UserDefaultsKeys {
        static let selectedLanguage = "selectedLanguage"
        static let isDarkMode = "isDarkMode"
        static let lastUsedDirectory = "lastUsedDirectory"
    }
    
    // MARK: - Error Messages
    struct ErrorMessages {
        static let fileTooLarge = "El archivo es demasiado grande"
        static let unsupportedFormat = "Formato de archivo no soportado"
        static let networkError = "Error de conexión"
        static let conversionFailed = "La conversión falló"
    }
}
