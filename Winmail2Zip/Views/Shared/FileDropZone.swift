//
//  FileDropZone.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import SwiftUI
import UniformTypeIdentifiers

#if os(iOS) || os(visionOS)
import UIKit
#endif

struct FileDropZone: View {
    
    // MARK: - Properties
    let onFileSelected: (URL) -> Void
    let allowedExtensions: [String]
    let maxFileSize: Int64
    let isEnabled: Bool
    
    @State private var isDragOver = false
    @State private var dragError: String?
    @State private var showFilePicker = false
    
    // MARK: - Initialization
    init(
        onFileSelected: @escaping (URL) -> Void,
        allowedExtensions: [String] = ["dat"],
        maxFileSize: Int64 = 100 * 1024 * 1024, // 100MB
        isEnabled: Bool = true
    ) {
        self.onFileSelected = onFileSelected
        self.allowedExtensions = allowedExtensions
        self.maxFileSize = maxFileSize
        self.isEnabled = isEnabled
    }
    
    // MARK: - Body
    var body: some View {
        VStack(spacing: 16) {
            // Zona de drop
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(dropZoneBackground)
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(dropZoneBorder, lineWidth: dropZoneBorderWidth)
                    )
                
                VStack(spacing: 12) {
                    // Icono principal
                    Image(systemName: dropZoneIcon)
                        .font(.system(size: 48, weight: .light))
                        .foregroundColor(dropZoneIconColor)
                    
                    // Texto principal
                    Text(dropZoneTitle)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(dropZoneTextColor)
                        .multilineTextAlignment(.center)
                    
                    // Texto secundario
                    Text(dropZoneSubtitle)
                        .font(.body)
                        .foregroundColor(dropZoneTextColor.opacity(0.7))
                        .multilineTextAlignment(.center)
                    
                    // Botón de selección manual
                    #if os(iOS) || os(visionOS)
                    if isEnabled {
                        CustomButton.secondary("Seleccionar Archivo", icon: "doc.badge.plus") {
                            showFilePicker = true
                        }
                    }
                    #endif
                }
                .padding(32)
            }
            .frame(height: 200)
            .onDrop(of: [.fileURL], isTargeted: $isDragOver) { providers in
                handleDrop(providers: providers)
            }
            .scaleEffect(isDragOver ? 1.02 : 1.0)
            .animation(.easeInOut(duration: 0.2), value: isDragOver)
            
            // Información de archivos soportados
            VStack(spacing: 8) {
                Text("Archivos soportados:")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                HStack(spacing: 16) {
                    Label("Extensión: .dat", systemImage: "doc.text")
                    Label("Tamaño: \(ByteCountFormatter.string(fromByteCount: maxFileSize, countStyle: .file))", systemImage: "externaldrive")
                }
                .font(.caption)
                .foregroundColor(.secondary)
            }
            
            // Error de drag & drop
            if let error = dragError {
                Text(error)
                    .font(.caption)
                    .foregroundColor(.red)
                    .padding(.horizontal)
                    .multilineTextAlignment(.center)
            }
        }
        #if os(iOS) || os(visionOS)
        .sheet(isPresented: $showFilePicker) {
            FilePickerView(
                allowedExtensions: allowedExtensions,
                maxFileSize: maxFileSize,
                onFileSelected: onFileSelected
            )
        }
        #endif
    }
    
    // MARK: - Computed Properties
    
    private var dropZoneBackground: Color {
        if !isEnabled {
            return .gray.opacity(0.1)
        }
        
        if isDragOver {
            return .blue.opacity(0.1)
        }
        
        return .gray.opacity(0.05)
    }
    
    private var dropZoneBorder: Color {
        if !isEnabled {
            return .gray.opacity(0.3)
        }
        
        if isDragOver {
            return .blue.opacity(0.5)
        }
        
        return .gray.opacity(0.3)
    }
    
    private var dropZoneBorderWidth: CGFloat {
        if isDragOver {
            return 2
        }
        return 1
    }
    
    private var dropZoneIcon: String {
        if !isEnabled {
            return "lock"
        }
        
        if isDragOver {
            return "arrow.down.circle.fill"
        }
        
        return "doc.badge.plus"
    }
    
    private var dropZoneIconColor: Color {
        if !isEnabled {
            return .gray
        }
        
        if isDragOver {
            return .blue
        }
        
        return .blue
    }
    
    private var dropZoneTextColor: Color {
        if !isEnabled {
            return .gray
        }
        
        return .primary
    }
    
    private var dropZoneTitle: String {
        if !isEnabled {
            return "Selección de archivos deshabilitada"
        }
        
        if isDragOver {
            return "Suelta el archivo aquí"
        }
        
        return "Arrastra y suelta un archivo"
    }
    
    private var dropZoneSubtitle: String {
        if !isEnabled {
            return "No se pueden seleccionar archivos en este momento"
        }
        
        if isDragOver {
            return "El archivo será validado automáticamente"
        }
        
        return "o haz clic en el botón para seleccionar manualmente"
    }
    
    // MARK: - Private Methods
    
    private func handleDrop(providers: [NSItemProvider]) -> Bool {
        guard isEnabled else { return false }
        
        for provider in providers {
            if provider.hasItemConformingToTypeIdentifier(UTType.fileURL.identifier) {
                provider.loadItem(forTypeIdentifier: UTType.fileURL.identifier, options: nil) { item, error in
                    DispatchQueue.main.async {
                        if let error = error {
                            self.dragError = "Error al cargar el archivo: \(error.localizedDescription)"
                            return
                        }
                        
                        if let data = item as? Data,
                           let url = URL(dataRepresentation: data, relativeTo: nil) {
                            self.validateAndProcessFile(url: url)
                        }
                    }
                }
                return true
            }
        }
        
        return false
    }
    
    private func validateAndProcessFile(url: URL) {
        // Validar extensión
        let fileExtension = url.pathExtension.lowercased()
        guard allowedExtensions.contains(fileExtension) else {
            dragError = "Formato de archivo no soportado. Solo se permiten archivos .dat"
            return
        }
        
        // Validar tamaño
        do {
            let attributes = try FileManager.default.attributesOfItem(atPath: url.path)
            if let fileSize = attributes[.size] as? Int64, fileSize > maxFileSize {
                dragError = "El archivo es demasiado grande. Tamaño máximo: \(ByteCountFormatter.string(fromByteCount: maxFileSize, countStyle: .file))"
                return
            }
        } catch {
            dragError = "No se pudo verificar el archivo: \(error.localizedDescription)"
            return
        }
        
        // Limpiar error y procesar archivo
        dragError = nil
        onFileSelected(url)
    }
}

// MARK: - File Picker View

#if os(iOS) || os(visionOS)
struct FilePickerView: UIViewControllerRepresentable {
    let allowedExtensions: [String]
    let maxFileSize: Int64
    let onFileSelected: (URL) -> Void
    
    func makeUIViewController(context: Context) -> UIDocumentPickerViewController {
        let picker = UIDocumentPickerViewController(forOpeningContentTypes: [UTType.data])
        picker.delegate = context.coordinator
        picker.allowsMultipleSelection = false
        return picker
    }
    
    func updateUIViewController(_ uiViewController: UIDocumentPickerViewController, context: Context) {}
    
    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }
    
    class Coordinator: NSObject, UIDocumentPickerDelegate {
        let parent: FilePickerView
        
        init(_ parent: FilePickerView) {
            self.parent = parent
        }
        
        func documentPicker(_ controller: UIDocumentPickerViewController, didPickDocumentsAt urls: [URL]) {
            guard let url = urls.first else { return }
            
            // Validar archivo seleccionado
            let fileExtension = url.pathExtension.lowercased()
            guard parent.allowedExtensions.contains(fileExtension) else {
                // Mostrar error de formato
                return
            }
            
            // Validar tamaño
            do {
                let attributes = try FileManager.default.attributesOfItem(atPath: url.path)
                if let fileSize = attributes[.size] as? Int64, fileSize > parent.maxFileSize {
                    // Mostrar error de tamaño
                    return
                }
            } catch {
                // Mostrar error de validación
                return
            }
            
            parent.onFileSelected(url)
        }
    }
}
#endif

// MARK: - Previews

#Preview("File Drop Zone - Enabled") {
    FileDropZone { url in
        print("Archivo seleccionado: \(url)")
    }
    .padding()
}

#Preview("File Drop Zone - Disabled") {
    FileDropZone(
        onFileSelected: { url in
            print("Archivo seleccionado: \(url)")
        },
        isEnabled: false
    )
    .padding()
}

#Preview("File Drop Zone - Drag Over") {
    FileDropZone { url in
        print("Archivo seleccionado: \(url)")
    }
    .padding()
}

// MARK: - Convenience Initializers

extension FileDropZone {
    
    /// Zona de drop por defecto para archivos .dat
    static func datFileDropZone(onFileSelected: @escaping (URL) -> Void) -> FileDropZone {
        return FileDropZone(
            onFileSelected: onFileSelected,
            allowedExtensions: ["dat"],
            maxFileSize: 100 * 1024 * 1024
        )
    }
    
    /// Zona de drop personalizada
    static func custom(
        allowedExtensions: [String],
        maxFileSize: Int64,
        onFileSelected: @escaping (URL) -> Void
    ) -> FileDropZone {
        return FileDropZone(
            onFileSelected: onFileSelected,
            allowedExtensions: allowedExtensions,
            maxFileSize: maxFileSize
        )
    }
}
