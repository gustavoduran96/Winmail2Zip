import SwiftUI
import UniformTypeIdentifiers

struct SimpleMainView: View {
    @StateObject private var viewModel = SimpleViewModel()
    @State private var isDragOver = false
    @State private var showingPrivacyPolicy = false
    @State private var showingTermsOfService = false
    
    var body: some View {
        VStack(spacing: 24) {
            // Header
            VStack(spacing: 16) {
                Image(systemName: "envelope.badge")
                    .font(.system(size: 64))
                    .foregroundColor(.blue)
                
                Text("Winmail2Zip")
                    .font(.largeTitle)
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
                    Text("Conversiones gratuitas ilimitadas")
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
            #if os(macOS)
            if viewModel.selectedFile == nil {
                SimpleFileDropZone(
                    isDragOver: $isDragOver,
                    onFileSelected: { url in
                        viewModel.selectFile(url)
                    }
                )
            }
            #endif
            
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
                            
                            Text("\(selectedFile.fileSize)")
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
                    
                    // Botones Convertir y Limpiar uno al lado del otro
                    if viewModel.canConvert {
                        HStack(spacing: 16) {
                            // Botón Convertir (cambia a verde y dice "Abrir Descargas" cuando es exitoso)
                            Button(action: {
                                if viewModel.showSuccess {
                                    viewModel.openDownloadsFolder()
                                } else {
                                    Task {
                                        await viewModel.convertFile()
                                    }
                                }
                            }) {
                                HStack(spacing: 8) {
                                    if viewModel.progress > 0 && viewModel.progress < 1.0 {
                                        ProgressView()
                                            .scaleEffect(0.8)
                                    } else if viewModel.showSuccess {
                                        Image(systemName: "folder")
                                            .font(.headline)
                                    } else {
                                        Image(systemName: "arrow.down.doc")
                                            .font(.headline)
                                    }
                                    
                                    if viewModel.progress > 0 && viewModel.progress < 1.0 {
                                        Text("Convirtiendo...")
                                            .font(.headline)
                                    } else if viewModel.showSuccess {
                                        Text("Abrir Descargas")
                                            .font(.headline)
                                    } else {
                                        Text("Convertir")
                                            .font(.headline)
                                    }
                                }
                                .foregroundColor(.white)
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(viewModel.showSuccess ? Color.green : Color.blue)
                                .cornerRadius(12)
                            }
                            .disabled(viewModel.progress > 0 && viewModel.progress < 1.0)
                            .buttonStyle(PlainButtonStyle())
                            
                            // Botón Limpiar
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
            
            Spacer()
            
            // Información legal
            VStack(spacing: 12) {
                HStack(spacing: 20) {
                    Button("Política de Privacidad") {
                        showingPrivacyPolicy = true
                    }
                    .buttonStyle(.plain)
                    .foregroundColor(.blue)
                    
                    Button("Términos de Servicio") {
                        showingTermsOfService = true
                    }
                    .buttonStyle(.plain)
                    .foregroundColor(.blue)
                }
                .font(.caption)
            }
        }
        .padding(24)
        .alert("Error", isPresented: $viewModel.showError) {
            Button("OK") { }
        } message: {
            Text(viewModel.errorMessage ?? "Error desconocido")
        }
        .onAppear {
            #if os(macOS)
            DispatchQueue.main.async {
                if let window = NSApplication.shared.windows.first {
                    window.styleMask.remove(.resizable)
                }
            }
            #endif
        }
        .sheet(isPresented: $showingPrivacyPolicy) {
            PrivacyPolicyView()
        }
        .sheet(isPresented: $showingTermsOfService) {
            TermsOfServiceView()
        }
    }
}

#if os(macOS)
// Componente específico de macOS
struct SimpleFileDropZone: View {
    @Binding var isDragOver: Bool
    let onFileSelected: (URL) -> Void
    
    var body: some View {
        VStack(spacing: 16) {
            Image(systemName: "arrow.down.circle")
                .font(.system(size: 48))
                .foregroundColor(.blue)
            
            Text("Arrastra y suelta un archivo .dat aquí")
                .font(.headline)
            
            Text("o")
                .font(.subheadline)
                .foregroundColor(.secondary)
            
            Button("Seleccionar archivo .dat") {
                let panel = NSOpenPanel()
                panel.allowedContentTypes = [UTType(filenameExtension: "dat")!]
                panel.allowsMultipleSelection = false
                panel.canChooseDirectories = false
                panel.canChooseFiles = true
                
                // Filtrar solo archivos .dat
                panel.nameFieldStringValue = "*.dat"
                
                if panel.runModal() == .OK {
                    if let url = panel.url {
                        // Verificar que sea un archivo .dat
                        if url.pathExtension.lowercased() == "dat" {
                            onFileSelected(url)
                        }
                    }
                }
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
        .onDrop(of: [.fileURL], isTargeted: $isDragOver) { providers in
            providers.first?.loadItem(forTypeIdentifier: UTType.fileURL.identifier, options: nil) { (data, error) in
                if let data = data as? Data,
                   let url = URL(dataRepresentation: data, relativeTo: nil) {
                    DispatchQueue.main.async {
                        if url.pathExtension.lowercased() == "dat" {
                            onFileSelected(url)
                        }
                    }
                }
            }
            return true
        }
    }
}
#endif

#Preview {
    SimpleMainView()
        .frame(width: 500, height: 600)
}
