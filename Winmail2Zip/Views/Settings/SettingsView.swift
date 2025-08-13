//
//  SettingsView.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import SwiftUI

struct SettingsView: View {
    
    // MARK: - Properties
    @StateObject private var viewModel = SettingsViewModel()
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Computed Properties
    
    private var toolbarPlacement: ToolbarItemPlacement {
        #if os(iOS) || os(visionOS)
        return .navigationBarTrailing
        #else
        return .primaryAction
        #endif
    }
    
    // MARK: - Body
    var body: some View {
        NavigationView {
            List {
                // Language Section
                languageSection
                
                // Theme Section
                themeSection
                
                // Preferences Section
                preferencesSection
                
                // App Information Section
                appInfoSection
                
                // Reset Section
                resetSection
            }
            .navigationTitle("Configuración")
            #if os(iOS) || os(visionOS)
            .navigationBarTitleDisplayMode(.large)
            #endif
            .toolbar {
                ToolbarItem(placement: toolbarPlacement) {
                    Button("Listo") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    // MARK: - Language Section
    private var languageSection: some View {
        Section {
            ForEach(Language.allCases) { language in
                HStack {
                    HStack(spacing: 8) {
                        Text(language.flag)
                            .font(.title2)
                        
                        Text(language.displayName)
                            .font(.body)
                    }
                    
                    Spacer()
                    
                    if viewModel.selectedLanguage == language {
                        Image(systemName: "checkmark")
                            .foregroundColor(.blue)
                            .font(.body)
                    }
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    viewModel.changeLanguage(to: language)
                }
            }
        } header: {
            Text("Idioma")
        } footer: {
            Text("El idioma se aplicará inmediatamente a toda la aplicación")
        }
    }
    
    // MARK: - Theme Section
    private var themeSection: some View {
        Section {
            ForEach(Theme.allCases, id: \.self) { theme in
                HStack {
                    HStack(spacing: 8) {
                        Image(systemName: theme.icon)
                            .font(.body)
                            .foregroundColor(themeColor(for: theme))
                        
                        Text(theme.displayName)
                            .font(.body)
                    }
                    
                    Spacer()
                    
                    if viewModel.selectedTheme == theme {
                        Image(systemName: "checkmark")
                            .foregroundColor(.blue)
                            .font(.body)
                    }
                }
                .contentShape(Rectangle())
                .onTapGesture {
                    viewModel.changeTheme(to: theme)
                }
            }
        } header: {
            Text("Tema")
        } footer: {
            Text("El tema automático sigue la configuración del sistema")
        }
    }
    
    // MARK: - Preferences Section
    private var preferencesSection: some View {
        Section {
            // File Size Warning Toggle
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Advertencia de tamaño")
                        .font(.body)
                    
                    Text("Mostrar advertencias para archivos grandes")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Toggle("", isOn: Binding(
                    get: { viewModel.showFileSizeWarning },
                    set: { viewModel.setFileSizeWarning($0) }
                ))
            }
            
            // Auto Cleanup Toggle
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Limpieza automática")
                        .font(.body)
                    
                    Text("Eliminar archivos temporales automáticamente")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Toggle("", isOn: Binding(
                    get: { viewModel.autoCleanupTempFiles },
                    set: { viewModel.setAutoCleanup($0) }
                ))
            }
            
            // Show History Toggle
            HStack {
                VStack(alignment: .leading, spacing: 4) {
                    Text("Mostrar historial")
                        .font(.body)
                    
                    Text("Mostrar historial de conversiones")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Toggle("", isOn: Binding(
                    get: { viewModel.showConversionHistory },
                    set: { viewModel.setShowConversionHistory($0) }
                ))
            }
        } header: {
            Text("Preferencias")
        } footer: {
            Text("Estas configuraciones se guardan automáticamente")
        }
    }
    
    // MARK: - App Information Section
    private var appInfoSection: some View {
        Section {
            let appInfo = viewModel.getAppInfo()
            
            ForEach(Array(appInfo.keys.sorted()), id: \.self) { key in
                HStack {
                    Text(key)
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    Spacer()
                    
                    Text(appInfo[key] ?? "")
                        .font(.body)
                        .foregroundColor(.primary)
                }
            }
        } header: {
            Text("Información de la Aplicación")
        }
    }
    
    // MARK: - Reset Section
    private var resetSection: some View {
        Section {
            CustomButton.danger("Restaurar Configuración por Defecto", icon: "arrow.clockwise") {
                showResetConfirmation = true
            }
        } footer: {
            Text("Esto restablecerá todas las configuraciones a sus valores predeterminados")
        }
        .alert("Restaurar Configuración", isPresented: $showResetConfirmation) {
            Button("Cancelar", role: .cancel) { }
            Button("Restaurar", role: .destructive) {
                viewModel.resetToDefaults()
            }
        } message: {
            Text("¿Estás seguro de que quieres restaurar todas las configuraciones? Esta acción no se puede deshacer.")
        }
    }
    
    // MARK: - Helper Methods
    
    private func themeColor(for theme: Theme) -> Color {
        switch theme {
        case .light:
            return .orange
        case .dark:
            return .purple
        case .auto:
            return .blue
        }
    }
    
    // MARK: - State
    @State private var showResetConfirmation = false
}

// MARK: - Previews

#Preview("SettingsView - Light Theme") {
    SettingsView()
        .preferredColorScheme(.light)
}

#Preview("SettingsView - Dark Theme") {
    SettingsView()
        .preferredColorScheme(.dark)
}

#Preview("SettingsView - System Theme") {
    SettingsView()
}

// MARK: - Extensions

extension SettingsView {
    
    /// Vista de configuración modal
    static func modal() -> some View {
        SettingsView()
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
    }
    
    /// Vista de configuración en navegación
    static func navigation() -> some View {
        SettingsView()
    }
}
