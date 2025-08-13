//
//  HelpView.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import SwiftUI

struct HelpView: View {
    
    // MARK: - Properties
    @Environment(\.dismiss) private var dismiss
    
    // MARK: - Computed Properties
    
    private var backgroundColor: Color {
        #if os(iOS) || os(visionOS)
        return Color(.systemGray6)
        #else
        return Color(.windowBackgroundColor)
        #endif
    }
    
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
            ScrollView {
                VStack(spacing: 24) {
                    // Header
                    headerSection
                    
                    // What is Winmail2Zip
                    whatIsSection
                    
                    // How to Use
                    howToUseSection
                    
                    // Supported Files
                    supportedFilesSection
                    
                    // Troubleshooting
                    troubleshootingSection
                    
                    // Contact & Support
                    contactSection
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 20)
            }
            .navigationTitle("Ayuda")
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
    
    // MARK: - Header Section
    private var headerSection: some View {
        VStack(spacing: 16) {
            Image(systemName: "questionmark.circle.fill")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            
            Text("¿Necesitas ayuda?")
                .font(.title)
                .fontWeight(.bold)
            
            Text("Aquí encontrarás toda la información que necesitas para usar Winmail2Zip")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
    }
    
    // MARK: - What is Winmail2Zip Section
    private var whatIsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionHeader("¿Qué es Winmail2Zip?", icon: "info.circle.fill")
            
            VStack(alignment: .leading, spacing: 12) {
                helpText("Winmail2Zip es una aplicación que convierte archivos winmail.dat a formato ZIP.")
                
                helpText("Los archivos winmail.dat son archivos de correo electrónico de Microsoft Outlook que contienen adjuntos y contenido HTML.")
                
                helpText("Esta aplicación te permite extraer fácilmente el contenido de estos archivos en un formato ZIP estándar que puedes abrir en cualquier sistema operativo.")
            }
        }
        .padding(20)
        .background(backgroundColor)
        .cornerRadius(12)
    }
    
    // MARK: - How to Use Section
    private var howToUseSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionHeader("Cómo usar la aplicación", icon: "hand.raised.fill")
            
            VStack(alignment: .leading, spacing: 16) {
                stepItem(
                    number: "1",
                    title: "Selecciona un archivo",
                    description: "Arrastra y suelta un archivo .dat o haz clic en 'Seleccionar Archivo'"
                )
                
                stepItem(
                    number: "2",
                    title: "Verifica la información",
                    description: "La aplicación validará automáticamente el formato y tamaño del archivo"
                )
                
                stepItem(
                    number: "3",
                    title: "Inicia la conversión",
                    description: "Haz clic en 'Convertir a ZIP' para procesar el archivo"
                )
                
                stepItem(
                    number: "4",
                    title: "Descarga el resultado",
                    description: "Una vez completada la conversión, descarga tu archivo ZIP"
                )
            }
        }
        .padding(20)
        .background(backgroundColor)
        .cornerRadius(12)
    }
    
    // MARK: - Supported Files Section
    private var supportedFilesSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionHeader("Archivos soportados", icon: "doc.text.fill")
            
            VStack(alignment: .leading, spacing: 12) {
                fileTypeItem(
                    extension: ".dat",
                    name: "Archivo Winmail",
                    description: "Archivos de correo electrónico de Microsoft Outlook"
                )
                
                fileTypeItem(
                    extension: ".zip",
                    name: "Archivo ZIP",
                    description: "Formato de salida estándar y universal"
                )
            }
            
            Divider()
            
            VStack(alignment: .leading, spacing: 8) {
                Text("Limitaciones:")
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text("• Tamaño máximo: 100 MB")
                Text("• Solo archivos .dat válidos")
                Text("• Requiere conexión a internet")
            }
            .font(.caption)
            .foregroundColor(.secondary)
        }
        .padding(20)
        .background(backgroundColor)
        .cornerRadius(12)
    }
    
    // MARK: - Troubleshooting Section
    private var troubleshootingSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionHeader("Solución de problemas", icon: "wrench.and.screwdriver.fill")
            
            VStack(alignment: .leading, spacing: 16) {
                problemItem(
                    problem: "El archivo no se puede seleccionar",
                    solution: "Verifica que el archivo tenga extensión .dat y no exceda 100 MB"
                )
                
                problemItem(
                    problem: "Error durante la conversión",
                    solution: "Verifica tu conexión a internet y que el archivo no esté corrupto"
                )
                
                problemItem(
                    problem: "La aplicación no responde",
                    solution: "Cierra y vuelve a abrir la aplicación, o reinicia tu dispositivo"
                )
                
                problemItem(
                    problem: "No se puede descargar el ZIP",
                    solution: "Verifica que tienes permisos de escritura en tu dispositivo"
                )
            }
        }
        .padding(20)
        .background(backgroundColor)
        .cornerRadius(12)
    }
    
    // MARK: - Contact Section
    private var contactSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionHeader("Contacto y soporte", icon: "envelope.fill")
            
            VStack(alignment: .leading, spacing: 12) {
                contactItem(
                    icon: "globe",
                    title: "Sitio web",
                    value: "winmail2zip.vercel.app",
                    action: {
                        // Abrir sitio web
                    }
                )
                
                contactItem(
                    icon: "doc.text",
                    title: "Documentación",
                    value: "Ver guía completa",
                    action: {
                        // Abrir documentación
                    }
                )
                
                contactItem(
                    icon: "questionmark.circle",
                    title: "FAQ",
                    value: "Preguntas frecuentes",
                    action: {
                        // Abrir FAQ
                    }
                )
            }
        }
        .padding(20)
        .background(backgroundColor)
        .cornerRadius(12)
    }
    
    // MARK: - Helper Views
    
    private func sectionHeader(_ title: String, icon: String) -> some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
            
            Text(title)
                .font(.title2)
                .fontWeight(.semibold)
        }
    }
    
    private func helpText(_ text: String) -> some View {
        Text(text)
            .font(.body)
            .foregroundColor(.primary)
    }
    
    private func stepItem(number: String, title: String, description: String) -> some View {
        HStack(alignment: .top, spacing: 16) {
            Text(number)
                .font(.title2)
                .fontWeight(.bold)
                .foregroundColor(.white)
                .frame(width: 32, height: 32)
                .background(Color.blue)
                .clipShape(Circle())
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(description)
                    .font(.body)
                    .foregroundColor(.secondary)
            }
        }
    }
    
    private func fileTypeItem(extension: String, name: String, description: String) -> some View {
        HStack(spacing: 16) {
            Text(`extension`)
                .font(.headline)
                .fontWeight(.bold)
                .foregroundColor(.blue)
                .frame(width: 60)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(name)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(description)
                    .font(.body)
                    .foregroundColor(.secondary)
            }
        }
    }
    
    private func problemItem(problem: String, solution: String) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Image(systemName: "exclamationmark.triangle.fill")
                    .foregroundColor(.orange)
                
                Text(problem)
                    .font(.headline)
                    .foregroundColor(.primary)
            }
            
            Text(solution)
                .font(.body)
                .foregroundColor(.secondary)
                .padding(.leading, 24)
        }
    }
    
    private func contactItem(icon: String, title: String, value: String, action: @escaping () -> Void) -> some View {
        Button(action: action) {
            HStack(spacing: 16) {
                Image(systemName: icon)
                    .font(.body)
                    .foregroundColor(.blue)
                    .frame(width: 20)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(title)
                        .font(.headline)
                        .foregroundColor(.primary)
                    
                    Text(value)
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Image(systemName: "chevron.right")
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .buttonStyle(PlainButtonStyle())
    }
}

// MARK: - Previews

#Preview("HelpView - Light Theme") {
    HelpView()
        .preferredColorScheme(.light)
}

#Preview("HelpView - Dark Theme") {
    HelpView()
        .preferredColorScheme(.dark)
}

// MARK: - Extensions

extension HelpView {
    
    /// Vista de ayuda modal
    static func modal() -> some View {
        HelpView()
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
    }
    
    /// Vista de ayuda en navegación
    static func navigation() -> some View {
        HelpView()
    }
}
