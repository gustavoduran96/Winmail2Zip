//
//  PrivacyPolicyView.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import SwiftUI

struct PrivacyPolicyView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Política de Privacidad")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.bottom, 10)
                    
                    Group {
                        Text("Última actualización: 13 de agosto de 2025")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Text("1. Información que Recopilamos")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("Winmail2Zip es una aplicación que convierte archivos .dat a formato ZIP. No recopilamos, almacenamos ni transmitimos información personal del usuario. Todas las conversiones se realizan localmente en su dispositivo.")
                        
                        Text("2. Uso de la Aplicación")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("La aplicación funciona completamente offline. Los archivos que seleccione para convertir se procesan únicamente en su dispositivo y no se envían a servidores externos.")
                        
                        Text("3. Almacenamiento de Archivos")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("Los archivos convertidos se guardan en su carpeta de Descargas (macOS) o se comparten a través del sistema de compartir de iOS. No mantenemos copias de sus archivos.")
                        
                        Text("4. Permisos de la Aplicación")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("La aplicación solicita acceso a archivos para permitir la selección de archivos .dat y acceso a la carpeta de Descargas para guardar los archivos convertidos.")
                        
                        Text("5. Contacto")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("Si tiene preguntas sobre esta política de privacidad, puede contactarnos a través de la información proporcionada en la aplicación.")
                    }
                    .font(.body)
                    
                    Spacer(minLength: 50)
                }
                .padding()
            }
            .navigationTitle("Política de Privacidad")
            #if os(iOS)
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cerrar") {
                        dismiss()
                    }
                }
            }
            #endif
        }
        #if os(macOS)
        .frame(minWidth: 500, minHeight: 600)
        #endif
    }
}

#Preview {
    PrivacyPolicyView()
}
