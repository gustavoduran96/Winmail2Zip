//
//  TermsOfServiceView.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import SwiftUI

struct TermsOfServiceView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(alignment: .leading, spacing: 20) {
                    Text("Términos de Servicio")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .padding(.bottom, 10)
                    
                    Group {
                        Text("Última actualización: 13 de agosto de 2025")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Text("1. Aceptación de los Términos")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("Al usar Winmail2Zip, usted acepta estos términos de servicio. Si no está de acuerdo con alguna parte de estos términos, no debe usar la aplicación.")
                        
                        Text("2. Descripción del Servicio")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("Winmail2Zip es una aplicación que convierte archivos .dat (TNEF) a formato ZIP. El servicio se proporciona 'tal como está' sin garantías de ningún tipo.")
                        
                        Text("3. Uso Aceptable")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("Usted se compromete a usar la aplicación solo para fines legítimos y de acuerdo con estos términos. No debe usar la aplicación para procesar contenido ilegal o dañino.")
                        
                        Text("4. Limitación de Responsabilidad")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("En ningún caso los desarrolladores de Winmail2Zip serán responsables por daños directos, indirectos, incidentales o consecuentes que surjan del uso de la aplicación.")
                        
                        Text("5. Propiedad Intelectual")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("La aplicación y su contenido están protegidos por derechos de autor y otras leyes de propiedad intelectual. Usted conserva todos los derechos sobre sus archivos.")
                        
                        Text("6. Modificaciones")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("Nos reservamos el derecho de modificar estos términos en cualquier momento. Los cambios entrarán en vigor inmediatamente después de su publicación.")
                        
                        Text("7. Terminación")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("Podemos terminar o suspender su acceso a la aplicación en cualquier momento, sin previo aviso, por cualquier motivo.")
                    }
                    .font(.body)
                    
                    Spacer(minLength: 50)
                }
                .padding()
            }
            .navigationTitle("Términos de Servicio")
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
    TermsOfServiceView()
}
