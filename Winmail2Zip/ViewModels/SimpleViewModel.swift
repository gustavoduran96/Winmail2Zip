import Foundation
import SwiftUI
import Combine
import UniformTypeIdentifiers

@MainActor
class SimpleViewModel: ObservableObject {
    @Published var selectedFile: URL?
    @Published var isConverting = false
    @Published var convertedFile: URL?
    @Published var errorMessage: String?
    @Published var showError = false
    @Published var showSuccess = false
    @Published var progress: Double = 0.0
    @Published var currentStep: String = ""
    #if os(iOS)
    @Published var shouldShowShareSheet = false
    #endif
    
    private let conversionService = SimpleConversionService()
    private var cancellables = Set<AnyCancellable>()
    
    var canConvert: Bool {
        return true // Siempre se puede convertir
    }
    
    var remainingConversions: Int {
        return -1 // No hay límite
    }
    
    var isUnlimited: Bool {
        return true // Siempre es unlimited
    }
    
    // Función para obtener información del estado (simplificada)
    var conversionStatus: (count: Int, remaining: Int, isUnlimited: Bool, canConvert: Bool) {
        return (
            count: 0,
            remaining: -1,
            isUnlimited: true,
            canConvert: true
        )
    }
    
    init() {
        // Suscribirse a los cambios de progreso del servicio
        conversionService.$progress
            .assign(to: \.progress, on: self)
            .store(in: &cancellables)
        
        conversionService.$currentStep
            .assign(to: \.currentStep, on: self)
            .store(in: &cancellables)
    }
    
    func selectFile(_ url: URL) {
        // En iOS, asegurar que el archivo tenga permisos de lectura
        #if os(iOS)
        // Solicitar acceso al archivo
        let shouldStopAccessing = url.startAccessingSecurityScopedResource()
        defer {
            if shouldStopAccessing {
                url.stopAccessingSecurityScopedResource()
            }
        }
        #endif
        
        selectedFile = url
        // Limpiar estado anterior
        convertedFile = nil
        showSuccess = false
        showError = false
        errorMessage = nil
    }
    
    func convertFile() async {
        guard let selectedFile = selectedFile else { return }
        
        isConverting = true
        showError = false
        errorMessage = nil
        
        do {
            // En iOS, asegurar acceso al archivo durante la conversión
            #if os(iOS)
            let shouldStopAccessing = selectedFile.startAccessingSecurityScopedResource()
            defer {
                if shouldStopAccessing {
                    selectedFile.stopAccessingSecurityScopedResource()
                }
            }
            #endif
            
            let convertedURL = try await conversionService.convertFile(selectedFile)
            convertedFile = convertedURL
            
            // Guardar automáticamente en la carpeta de Descargas
            await saveToDownloads(convertedURL)
            
            showSuccess = true
        } catch {
            errorMessage = error.localizedDescription
            showError = true
        }
        
        isConverting = false
    }
    
    private func saveToDownloads(_ sourceURL: URL) async {
        do {
            #if os(macOS)
            // En macOS: guardar en la carpeta de Descargas
            let downloadsURL = FileManager.default.urls(for: .downloadsDirectory, in: .userDomainMask).first!
            let destinationURL = downloadsURL.appendingPathComponent(sourceURL.lastPathComponent)
            
            // Si ya existe un archivo con el mismo nombre, añadir timestamp
            var finalDestinationURL = destinationURL
            var counter = 1
            while FileManager.default.fileExists(atPath: finalDestinationURL.path) {
                let nameWithoutExtension = destinationURL.deletingPathExtension().lastPathComponent
                let fileExtension = destinationURL.pathExtension
                let timestamp = Int(Date().timeIntervalSince1970)
                finalDestinationURL = downloadsURL.appendingPathComponent("\(nameWithoutExtension)_\(timestamp).\(fileExtension)")
                counter += 1
            }
            
            try FileManager.default.copyItem(at: sourceURL, to: finalDestinationURL)
            
            // Limpiar archivo temporal
            conversionService.cleanupTempFile(sourceURL)
            
            // Mostrar notificación de éxito
            DispatchQueue.main.async {
                self.showSuccess = true
            }
            
            #else
            // En iOS: usar directorio de caché personalizado para mejor compatibilidad
            let cachesDirectory = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first!
            let exportsDirectory = cachesDirectory.appendingPathComponent("Exports", isDirectory: true)
            
            // Crear directorio de exportaciones si no existe
            if !FileManager.default.fileExists(atPath: exportsDirectory.path) {
                try FileManager.default.createDirectory(at: exportsDirectory, withIntermediateDirectories: true)
            }
            
            let destinationURL = exportsDirectory.appendingPathComponent(sourceURL.lastPathComponent)
            
            // Si ya existe un archivo con el mismo nombre, añadir timestamp
            var finalDestinationURL = destinationURL
            var counter = 1
            while FileManager.default.fileExists(atPath: finalDestinationURL.path) {
                let nameWithoutExtension = destinationURL.deletingPathExtension().lastPathComponent
                let fileExtension = destinationURL.pathExtension
                let timestamp = Int(Date().timeIntervalSince1970)
                finalDestinationURL = exportsDirectory.appendingPathComponent("\(nameWithoutExtension)_\(timestamp).\(fileExtension)")
                counter += 1
            }
            
            // Copiar archivo en background thread
            try await Task.detached(priority: .userInitiated) {
                try FileManager.default.copyItem(at: sourceURL, to: finalDestinationURL)
            }.value
            
            // Verificar que el archivo existe y es accesible
            guard FileManager.default.fileExists(atPath: finalDestinationURL.path) else {
                throw NSError(domain: "FileError", code: -1, userInfo: [NSLocalizedDescriptionKey: "El archivo de exportación no se creó correctamente"])
            }
            
            // Actualizar el archivo convertido para usar la nueva ubicación
            await MainActor.run {
                self.convertedFile = finalDestinationURL
                self.showSuccess = true
            }
            
            #if os(iOS)
            // En iOS, lanzar automáticamente el share sheet después de preparar el archivo
            await MainActor.run {
                self.shouldShowShareSheet = true
            }
            #endif
            #endif
            
        } catch {
            await MainActor.run {
                self.errorMessage = "Error al guardar: \(error.localizedDescription)"
                self.showError = true
            }
        }
    }
    
    func clearSelection() {
        selectedFile = nil
        convertedFile = nil
        showSuccess = false
        showError = false
        errorMessage = nil
        progress = 0.0
        currentStep = ""
        #if os(iOS)
        shouldShowShareSheet = false
        #endif
        
        // Limpiar archivos temporales si existen
        if let convertedFile = convertedFile {
            conversionService.cleanupTempFile(convertedFile)
        }
        
        #if os(iOS)
        // En iOS, también limpiar archivos del directorio de exportaciones
        let cachesDirectory = FileManager.default.urls(for: .cachesDirectory, in: .userDomainMask).first!
        let exportsDirectory = cachesDirectory.appendingPathComponent("Exports", isDirectory: true)
        
        if FileManager.default.fileExists(atPath: exportsDirectory.path) {
            do {
                let exportFiles = try FileManager.default.contentsOfDirectory(at: exportsDirectory, includingPropertiesForKeys: nil)
                for fileURL in exportFiles {
                    if fileURL.pathExtension == "zip" {
                        try FileManager.default.removeItem(at: fileURL)
                    }
                }
            } catch {
                print("Error limpiando archivos de exportación en iOS: \(error)")
            }
        }
        #endif
    }
    
    func upgradeToUnlimited() {
        conversionService.upgradeToUnlimited()
    }
    
    func openDownloadsFolder() {
        if let downloadsURL = FileManager.default.urls(for: .downloadsDirectory, in: .userDomainMask).first {
            // Abrir la carpeta de Descargas y seleccionar el archivo convertido
            if let convertedFile = convertedFile {
                let fileName = convertedFile.lastPathComponent
                let fileURL = downloadsURL.appendingPathComponent(fileName)
                
                // Verificar si el archivo existe en Descargas
                if FileManager.default.fileExists(atPath: fileURL.path) {
                    #if os(macOS)
                    // Seleccionar el archivo específico en Finder (solo macOS)
                    NSWorkspace.shared.selectFile(fileURL.path, inFileViewerRootedAtPath: downloadsURL.path)
                    #else
                    // En iOS, solo abrir la carpeta de Descargas
                    // Nota: En iOS no hay acceso directo a la carpeta de Descargas del sistema
                    print("📁 Archivo guardado en: \(fileURL.path)")
                    #endif
                } else {
                    #if os(macOS)
                    // Si no existe, abrir la carpeta de Descargas (solo macOS)
                    NSWorkspace.shared.open(downloadsURL)
                    #else
                    // En iOS, mostrar mensaje
                    print("📁 Archivo guardado en: \(downloadsURL.path)")
                    #endif
                }
            } else {
                #if os(macOS)
                // Si no hay archivo convertido, abrir la carpeta de Descargas (solo macOS)
                NSWorkspace.shared.open(downloadsURL)
                #else
                // En iOS, mostrar mensaje
                print("📁 Carpeta de descargas: \(downloadsURL.path)")
                #endif
            }
        }
    }
}
