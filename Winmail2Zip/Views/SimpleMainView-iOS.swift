#if os(iOS)
import SwiftUI
import UniformTypeIdentifiers

struct SimpleMainViewiOS: View {
    @StateObject private var viewModel = SimpleViewModel()
    @State private var isDragOver = false
    @State private var showingShareSheet = false
    @State private var showingPrivacyPolicy = false
    @State private var showingTermsOfService = false
    @State private var showingDocumentPicker = false
    
    var body: some View {
        ScrollView(.vertical, showsIndicators: false) {
            VStack(spacing: 16) {
                // Header
                VStack(spacing: 16) {
                    HStack {
                        Spacer()
                        Menu {
                            Button("Política de Privacidad") {
                                showingPrivacyPolicy = true
                            }
                            Button("Términos de Servicio") {
                                showingTermsOfService = true
                            }
                        } label: {
                            Image(systemName: "ellipsis.circle")
                                .font(.title2)
                                .foregroundColor(.blue)
                        }
                        .padding(8)
                    }
                    
                    Image(systemName: "envelope.badge")
                        .font(.system(size: 48))
                        .foregroundColor(.blue)
                    
                    Text("Winmail2Zip")
                        .font(.title)
                        .fontWeight(.bold)
                    
                    Text("Convierte archivos .dat a ZIP")
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                }
                
                // Información de la aplicación gratuita
                HStack(spacing: 12) {
                    HStack(spacing: 8) {
                        Image(systemName: "gift.fill")
                            .foregroundColor(.green)
                            .font(.caption)
                        Text("Conversiones gratuitas")
                            .font(.subheadline)
                            .fontWeight(.medium)
                            .foregroundColor(.primary)
                    }
                    
                    Spacer()
                    
                    Text("Sin límites")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                .padding(.horizontal, 16)
                .padding(.vertical, 12)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(8)
                

                
                // Área de selección de archivo (solo visible cuando no hay archivo seleccionado)
                if viewModel.selectedFile == nil {
                    FileDropZoneiOS(onFileSelected: { url in
                        viewModel.selectFile(url)
                    })
                }
                
                // Archivo seleccionado
                if let selectedFile = viewModel.selectedFile {
                    VStack(spacing: 12) {
                        HStack {
                            Image(systemName: "doc.zipper")
                                .foregroundColor(.blue)
                                .font(.title2)
                            
                            VStack(alignment: .leading, spacing: 4) {
                                Text(selectedFile.lastPathComponent)
                                    .font(.headline)
                                    .lineLimit(1)
                                
                                Text("Archivo seleccionado")
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                            
                            Spacer()
                            
                            // Botón X para cambiar archivo
                            Button(action: {
                                viewModel.clearSelection()
                            }) {
                                if viewModel.showSuccess {
                                    // ✅ Verde cuando la conversión se completa exitosamente
                                    Image(systemName: "checkmark.circle.fill")
                                        .foregroundColor(.green)
                                        .font(.title2)
                                } else {
                                    // X roja para cambiar archivo cuando no hay conversión exitosa
                                    Image(systemName: "xmark.circle.fill")
                                        .foregroundColor(.red)
                                        .font(.title2)
                                }
                            }
                            .buttonStyle(PlainButtonStyle())
                        }
                        .padding(16)
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(12)
                        
                        // Botón Convertir (solo visible cuando no se ha completado la conversión)
                        if viewModel.canConvert && !viewModel.showSuccess {
                            Button(action: {
                                Task {
                                    await viewModel.convertFile()
                                }
                            }) {
                                HStack(spacing: 8) {
                                    if viewModel.progress > 0 && viewModel.progress < 1.0 {
                                        ProgressView()
                                            .scaleEffect(0.8)
                                    } else {
                                        Image(systemName: "arrow.down.doc")
                                            .font(.headline)
                                    }
                                    
                                    if viewModel.progress > 0 && viewModel.progress < 1.0 {
                                        Text("Convirtiendo...")
                                            .font(.headline)
                                    } else {
                                        Text("Convertir")
                                        .font(.headline)
                                    }
                                }
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .cornerRadius(12)
                            }
                            .disabled(viewModel.progress > 0 && viewModel.progress < 1.0)
                            .buttonStyle(PlainButtonStyle())
                        }
                        
                        // Progreso de conversión
                        if viewModel.progress > 0 && viewModel.progress < 1.0 {
                            VStack(spacing: 8) {
                                ProgressView(value: viewModel.progress)
                                    .progressViewStyle(LinearProgressViewStyle())
                                
                                Text(viewModel.currentStep)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                }
                
                // Botones después de conversión
                if viewModel.showSuccess {
                    VStack(spacing: 16) {
                        Button(action: {
                            viewModel.shouldShowShareSheet = true
                        }) {
                            HStack(spacing: 8) {
                                Image(systemName: "square.and.arrow.up")
                                    .font(.headline)
                                Text("Compartir archivo")
                                    .font(.headline)
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.green)
                            .cornerRadius(12)
                        }
                        .buttonStyle(PlainButtonStyle())
                        
                        Button(action: {
                            viewModel.clearSelection()
                        }) {
                            HStack(spacing: 8) {
                                Image(systemName: "trash")
                                    .font(.headline)
                                Text("Limpiar")
                                    .font(.headline)
                            }
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.red)
                            .cornerRadius(12)
                        }
                        .buttonStyle(PlainButtonStyle())
                    }
                } else if viewModel.selectedFile != nil {
                    // Botón Limpiar cuando hay archivo seleccionado pero no convertido
                    Button(action: {
                        viewModel.clearSelection()
                    }) {
                        HStack(spacing: 8) {
                            Image(systemName: "trash")
                                .font(.headline)
                            Text("Limpiar")
                                .font(.headline)
                        }
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.red)
                        .cornerRadius(12)
                    }
                    .buttonStyle(PlainButtonStyle())
                }
                
                Spacer()
            }
            .padding(24)
        }
        .alert("Error", isPresented: $viewModel.showError) {
            Button("OK") { }
        } message: {
            Text(viewModel.errorMessage ?? "Error desconocido")
        }
        .sheet(isPresented: $viewModel.shouldShowShareSheet) {
            if let convertedFile = viewModel.convertedFile {
                ShareSheet(activityItems: [convertedFile])
                    .onDisappear {
                        // Resetear el estado del share sheet cuando se cierre
                        viewModel.shouldShowShareSheet = false
                    }
            }
        }
        .onChange(of: viewModel.shouldShowShareSheet) { oldValue, newValue in
            if newValue {
                // Asegurar que el archivo tenga el UTType correcto para evitar errores -10814
                if let convertedFile = viewModel.convertedFile {
                    print("📁 Compartiendo archivo: \(convertedFile.path)")
                    print("📁 UTType: \(convertedFile.pathExtension)")
                }
            }
        }
        .sheet(isPresented: $showingPrivacyPolicy) {
            PrivacyPolicySheet()
        }
        .sheet(isPresented: $showingTermsOfService) {
            TermsOfServiceSheet()
        }
    }
}

// Componentes auxiliares
struct FileDropZoneiOS: View {
    let onFileSelected: (URL) -> Void
    @State private var showingDocumentPicker = false
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "arrow.down.circle")
                .font(.system(size: 48))
                .foregroundColor(.blue)
            
            Button("Seleccionar archivo .dat") {
                showingDocumentPicker = true
            }
            .buttonStyle(.borderedProminent)
            .controlSize(.large)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(32)
        .background(
            RoundedRectangle(cornerRadius: 12)
                .fill(Color.gray.opacity(0.1))
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color.gray.opacity(0.3), lineWidth: 2)
                )
        )
        .fileImporter(
            isPresented: $showingDocumentPicker,
            allowedContentTypes: [UTType(filenameExtension: "dat")!],
            allowsMultipleSelection: false
        ) { result in
            switch result {
            case .success(let urls):
                if let url = urls.first {
                    onFileSelected(url)
                }
            case .failure(let error):
                print("Error seleccionando archivo: \(error.localizedDescription)")
            }
        }
    }
}

struct ShareSheet: UIViewControllerRepresentable {
    let activityItems: [Any]
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        let activityViewController = UIActivityViewController(activityItems: activityItems, applicationActivities: nil)
        
        // Configurar tipos de actividad excluidos para archivos ZIP
        activityViewController.excludedActivityTypes = [
            .assignToContact,
            .addToReadingList,
            .openInIBooks,
            .markupAsPDF
        ]
        
        // Configurar para archivos ZIP
        if let url = activityItems.first as? URL, url.pathExtension.lowercased() == "zip" {
            activityViewController.setValue("Archivo ZIP", forKey: "subject")
        }
        
        return activityViewController
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {}
}

struct PrivacyPolicySheet: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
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
                        
                        Text("Los archivos convertidos se comparten a través del sistema de compartir de iOS. No mantenemos copias de sus archivos.")
                        
                        Text("4. Permisos de la Aplicación")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("La aplicación solicita acceso a archivos para permitir la selección de archivos .dat.")
                        
                        Text("5. Contacto")
                            .font(.title2)
                            .fontWeight(.semibold)
                        
                        Text("Si tiene preguntas sobre esta política de privacidad, puede contactarnos a través de correo electrónico a la dirección: support@winmail2zip.com ")
                    }
                    .font(.body)
                    
                    Spacer(minLength: 50)
                }
                .padding()
            }
            .navigationTitle("Política de Privacidad")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cerrar") {
                        dismiss()
                    }
                }
            }
        }
    }
}

struct TermsOfServiceSheet: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationStack {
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
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cerrar") {
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    SimpleMainViewiOS()
}
#endif
