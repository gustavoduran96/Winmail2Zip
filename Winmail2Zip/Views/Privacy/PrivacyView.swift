//
//  PrivacyView.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import SwiftUI

struct PrivacyView: View {
    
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
    
    private var secondaryBackgroundColor: Color {
        #if os(iOS) || os(visionOS)
        return Color(.systemGray5)
        #else
        return Color(.controlBackgroundColor)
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
                    
                    // Data Collection
                    dataCollectionSection
                    
                    // Data Usage
                    dataUsageSection
                    
                    // Data Security
                    dataSecuritySection
                    
                    // Third Party Services
                    thirdPartySection
                    
                    // User Rights
                    userRightsSection
                    
                    // Contact
                    contactSection
                }
                .padding(.horizontal, 20)
                .padding(.vertical, 20)
            }
            .navigationTitle("Privacidad")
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
            Image(systemName: "lock.shield.fill")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            
            Text("Política de Privacidad")
                .font(.title)
                .fontWeight(.bold)
            
            Text("Tu privacidad es importante para nosotros")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
    }
    
    // MARK: - Data Collection Section
    private var dataCollectionSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionHeader("Recopilación de Datos", icon: "folder.fill")
            
            VStack(alignment: .leading, spacing: 12) {
                privacyText("Winmail2Zip recopila la mínima cantidad de datos necesarios para su funcionamiento:")
                
                VStack(alignment: .leading, spacing: 8) {
                    dataItem(
                        icon: "doc.text",
                        title: "Archivos de entrada",
                        description: "Los archivos .dat que seleccionas para convertir"
                    )
                    
                    dataItem(
                        icon: "gear",
                        title: "Configuraciones",
                        description: "Tus preferencias de idioma, tema y configuraciones"
                    )
                    
                    dataItem(
                        icon: "chart.bar",
                        title: "Métricas de uso",
                        description: "Información anónima sobre el uso de la aplicación"
                    )
                }
            }
        }
        .padding(20)
        .background(backgroundColor)
        .cornerRadius(12)
    }
    
    // MARK: - Data Usage Section
    private var dataUsageSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionHeader("Uso de Datos", icon: "chart.bar.fill")
            
            VStack(alignment: .leading, spacing: 12) {
                privacyText("Los datos que procesas se utilizan únicamente para:")
                
                VStack(alignment: .leading, spacing: 8) {
                    bulletPoint("Convertir archivos winmail.dat a formato ZIP")
                    bulletPoint("Proporcionar la funcionalidad principal de la aplicación")
                    bulletPoint("Mejorar la experiencia del usuario")
                }
                
                privacyText("No utilizamos tus datos para:")
                
                VStack(alignment: .leading, spacing: 8) {
                    bulletPoint("Publicidad o marketing")
                    bulletPoint("Vender a terceros")
                    bulletPoint("Análisis de comportamiento")
                }
            }
        }
        .padding(20)
        .background(backgroundColor)
        .cornerRadius(12)
    }
    
    // MARK: - Data Security Section
    private var dataSecuritySection: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionHeader("Seguridad de Datos", icon: "lock.shield.fill")
            
            VStack(alignment: .leading, spacing: 12) {
                privacyText("Implementamos medidas de seguridad para proteger tus datos:")
                
                VStack(alignment: .leading, spacing: 8) {
                    bulletPoint("Conexiones HTTPS seguras")
                    bulletPoint("Eliminación automática de archivos temporales")
                    bulletPoint("No almacenamiento permanente de archivos")
                    bulletPoint("Acceso restringido a datos del servidor")
                }
                
                privacyText("Tus archivos se procesan de forma segura y se eliminan automáticamente después de la conversión.")
            }
        }
        .padding(20)
        .background(backgroundColor)
        .cornerRadius(12)
    }
    
    // MARK: - Third Party Services Section
    private var thirdPartySection: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionHeader("Servicios de Terceros", icon: "network")
            
            VStack(alignment: .leading, spacing: 12) {
                privacyText("Utilizamos los siguientes servicios de terceros:")
                
                VStack(alignment: .leading, spacing: 8) {
                    bulletPoint("Vercel: Para el alojamiento y procesamiento de archivos")
                    bulletPoint("Cloudflare: Para la protección DDoS y CDN")
                }
                
                privacyText("Estos servicios tienen sus propias políticas de privacidad y cumplen con estándares de seguridad internacionales.")
            }
        }
        .padding(20)
        .background(backgroundColor)
        .cornerRadius(12)
    }
    
    // MARK: - User Rights Section
    private var userRightsSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionHeader("Derechos del Usuario", icon: "person.crop.circle.fill")
            
            VStack(alignment: .leading, spacing: 12) {
                privacyText("Tienes derecho a:")
                
                VStack(alignment: .leading, spacing: 8) {
                    bulletPoint("Acceder a tus datos personales")
                    bulletPoint("Solicitar la eliminación de tus datos")
                    bulletPoint("Obtener una copia de tus datos")
                    bulletPoint("Retirar tu consentimiento en cualquier momento")
                }
                
                privacyText("Para ejercer estos derechos, contáctanos a través de los medios proporcionados.")
            }
        }
        .padding(20)
        .background(backgroundColor)
        .cornerRadius(12)
    }
    
    // MARK: - Contact Section
    private var contactSection: some View {
        VStack(alignment: .leading, spacing: 16) {
            sectionHeader("Contacto", icon: "envelope.fill")
            
            VStack(alignment: .leading, spacing: 12) {
                privacyText("Si tienes preguntas sobre esta política de privacidad:")
                
                VStack(alignment: .leading, spacing: 8) {
                    bulletPoint("Email: privacy@winmail2zip.com")
                    bulletPoint("Sitio web: winmail2zip.vercel.app")
                    bulletPoint("Formulario de contacto en la aplicación")
                }
                
                privacyText("Responderemos a todas las consultas en un plazo máximo de 30 días.")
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
    
    private func privacyText(_ text: String) -> some View {
        Text(text)
            .font(.body)
            .foregroundColor(.primary)
    }
    
    private func dataItem(icon: String, title: String, description: String) -> some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.body)
                .foregroundColor(.blue)
                .frame(width: 20)
            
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
    
    private func bulletPoint(_ text: String) -> some View {
        HStack(alignment: .top, spacing: 8) {
            Text("•")
                .font(.body)
                .foregroundColor(.blue)
                .frame(width: 20)
            
            Text(text)
                .font(.body)
                .foregroundColor(.primary)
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
        .padding(16)
        .background(secondaryBackgroundColor)
        .cornerRadius(12)
    }
}

// MARK: - Previews

#Preview("PrivacyView - Light Theme") {
    PrivacyView()
        .preferredColorScheme(.light)
}

#Preview("PrivacyView - Dark Theme") {
    PrivacyView()
        .preferredColorScheme(.dark)
}

// MARK: - Extensions

extension PrivacyView {
    
    /// Vista de privacidad modal
    static func modal() -> some View {
        PrivacyView()
            .presentationDetents([.large])
            .presentationDragIndicator(.visible)
    }
    
    /// Vista de privacidad en navegación
    static func navigation() -> some View {
        PrivacyView()
    }
}
