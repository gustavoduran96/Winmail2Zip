import Foundation
import Combine
import ZIPFoundation
import TNEFSwift
import SwiftUI

class SimpleConversionService: ObservableObject {
    @Published var progress: Double = 0.0
    @Published var currentStep: String = ""
    
    func canConvert() -> Bool {
        return true // Siempre se puede convertir
    }
    
    func convertFile(_ fileURL: URL) async throws -> URL {
        currentStep = "Iniciando conversión..."
        
        do {
            // Paso 1: Leer el archivo TNEF
            currentStep = "Leyendo archivo TNEF..."
            progress = 0.1
            
            let tnefData = try Data(contentsOf: fileURL)
            print("📁 Archivo leído: \(fileURL.lastPathComponent), tamaño: \(tnefData.count) bytes")
            
            // Paso 2: Parsear el archivo TNEF usando tnef-swift
            currentStep = "Parseando contenido TNEF..."
            progress = 0.3
            
            guard let tnefMessage = TNEFSwift.parseTNEF(data: tnefData) else {
                print("❌ TNEFSwift.parseTNEF retornó nil")
                throw SimpleConversionError.tnefParsingFailed
            }
            
            print("✅ TNEF parseado exitosamente")
            print("📎 Adjuntos encontrados: \(tnefMessage.attachments.count)")
            print("📝 Cuerpo del mensaje: \(tnefMessage.body.count) caracteres")
            print("🌐 HTML del mensaje: \(tnefMessage.bodyHTML.count) caracteres")
            
            // Debug: mostrar detalles de cada adjunto
            for (index, attachment) in tnefMessage.attachments.enumerated() {
                print("📎 Adjunto \(index + 1): '\(attachment.title)', datos: \(attachment.data.count) bytes")
            }
            
            // Paso 3: Crear archivo ZIP temporal con nombre único
            currentStep = "Creando archivo ZIP..."
            progress = 0.7
            
            let tempZipURL = try createTempZipFile(from: tnefMessage, originalName: fileURL.deletingPathExtension().lastPathComponent)
            
            // Paso 4: Completar conversión
            currentStep = "Conversión completada"
            progress = 1.0
            
            print("🎯 Conversión exitosa! Archivo convertido gratuitamente")
            
            return tempZipURL
            
        } catch {
            currentStep = "Error en la conversión"
            print("❌ Error en conversión: \(error)")
            throw error
        }
    }
    
    private func createTempZipFile(from tnefMessage: TNEFMessage, originalName: String) throws -> URL {
        // Usar el directorio temporal del sistema
        let tempDir = FileManager.default.temporaryDirectory
        
        // Crear un nombre único y seguro para el archivo ZIP
        let uniqueID = UUID().uuidString.prefix(8)
        let safeOriginalName = originalName
            .replacingOccurrences(of: " ", with: "_")
            .replacingOccurrences(of: "/", with: "_")
            .replacingOccurrences(of: "\\", with: "_")
            .replacingOccurrences(of: ":", with: "_")
        
        let tempZipURL = tempDir.appendingPathComponent("\(safeOriginalName)_\(uniqueID).zip")
        
        // Crear archivo ZIP usando ZIPFoundation
        let archive = try Archive(url: tempZipURL, accessMode: .create)
        
        var addedFiles = 0
        
        // Procesar adjuntos
        for attachment in tnefMessage.attachments {
            let attachmentData = attachment.data
            if !attachmentData.isEmpty {
                // Crear nombre de archivo seguro y limpiar caracteres NUL
                let rawFilename = attachment.title.isEmpty ? "attachment_\(UUID().uuidString.prefix(8))" : attachment.title
                
                // Limpiar caracteres NUL y otros caracteres problemáticos
                let cleanFilename = rawFilename
                    .replacingOccurrences(of: "\0", with: "") // Eliminar caracteres NUL
                    .trimmingCharacters(in: .whitespacesAndNewlines) // Eliminar espacios al inicio/final
                
                let safeFilename = cleanFilename
                    .replacingOccurrences(of: " ", with: "_")
                    .replacingOccurrences(of: "/", with: "_")
                    .replacingOccurrences(of: "\\", with: "_")
                    .replacingOccurrences(of: ":", with: "_")
                    .replacingOccurrences(of: "<", with: "_")
                    .replacingOccurrences(of: ">", with: "_")
                    .replacingOccurrences(of: "|", with: "_")
                    .replacingOccurrences(of: "?", with: "_")
                    .replacingOccurrences(of: "*", with: "_")
                
                // Si el nombre está vacío después de la limpieza, usar un nombre por defecto
                let finalFilename = safeFilename.isEmpty ? "attachment_\(UUID().uuidString.prefix(8))" : safeFilename
                
                print("🧹 Nombre original: '\(rawFilename)' -> Limpio: '\(finalFilename)'")
                
                // Crear archivo temporal
                let tempAttachmentURL = tempDir.appendingPathComponent("\(finalFilename)_\(UUID().uuidString.prefix(8))")
                
                do {
                    try attachmentData.write(to: tempAttachmentURL)
                    
                    // Añadir al ZIP usando el nombre limpio
                    try archive.addEntry(with: finalFilename, fileURL: tempAttachmentURL)
                    addedFiles += 1
                    print("✅ Adjunto añadido: \(finalFilename)")
                    
                    // Limpiar archivo temporal inmediatamente
                    try? FileManager.default.removeItem(at: tempAttachmentURL)
                } catch {
                    print("❌ Error procesando adjunto \(finalFilename): \(error)")
                    // Continuar con el siguiente archivo
                }
            }
        }
        
        // Procesar cuerpo del mensaje si existe
        if !tnefMessage.body.isEmpty {
            let tempBodyURL = tempDir.appendingPathComponent("message_body_\(UUID().uuidString.prefix(8)).txt")
            do {
                try tnefMessage.body.write(to: tempBodyURL, atomically: true, encoding: .utf8)
                try archive.addEntry(with: "message_body.txt", fileURL: tempBodyURL)
                addedFiles += 1
                try? FileManager.default.removeItem(at: tempBodyURL)
            } catch {
                print("Error procesando cuerpo del mensaje: \(error)")
            }
        }
        
        // Procesar HTML del mensaje si existe
        if !tnefMessage.bodyHTML.isEmpty {
            let tempHTMLURL = tempDir.appendingPathComponent("message_html_\(UUID().uuidString.prefix(8)).html")
            do {
                try tnefMessage.bodyHTML.write(to: tempHTMLURL, atomically: true, encoding: .utf8)
                try archive.addEntry(with: "message_body.html", fileURL: tempHTMLURL)
                addedFiles += 1
                try? FileManager.default.removeItem(at: tempHTMLURL)
            } catch {
                print("❌ Error procesando HTML del mensaje: \(error)")
            }
        }
        
        // El archivo ZIP se cierra automáticamente cuando sale del scope
        // Verificar que se añadieron archivos
        guard addedFiles > 0 else {
            throw SimpleConversionError.noFilesToAdd
        }
        
        print("🎯 Archivo ZIP creado exitosamente con \(addedFiles) archivos")
        print("📁 Ubicación del ZIP: \(tempZipURL.path)")
        
        // Verificar que el archivo ZIP se creó correctamente
        let fileAttributes = try FileManager.default.attributesOfItem(atPath: tempZipURL.path)
        let fileSize = fileAttributes[.size] as? Int64 ?? 0
        print("📏 Tamaño del archivo ZIP: \(fileSize) bytes")
        
        if fileSize == 0 {
            throw SimpleConversionError.zipCreationFailed
        }
        
        return tempZipURL
    }
    
    private func getFileExtension(for filename: String) -> String {
        let components = filename.components(separatedBy: ".")
        if components.count > 1 {
            return components.last ?? "bin"
        }
        return "bin"
    }
    
    /// Limpia archivos temporales después de que el usuario guarde o descarte el archivo
    func cleanupTempFile(_ tempURL: URL) {
        DispatchQueue.global(qos: .utility).async {
            try? FileManager.default.removeItem(at: tempURL)
        }
    }
    
    private func createOutputDirectory() throws -> URL {
        let documentsPath = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first!
        let outputDir = documentsPath.appendingPathComponent("Winmail2Zip")
        
        if !FileManager.default.fileExists(atPath: outputDir.path) {
            try FileManager.default.createDirectory(at: outputDir, withIntermediateDirectories: true)
        }
        
        return outputDir
    }
    
    func upgradeToUnlimited() {
        // No hay límite gratuito, esta función ya no es necesaria
        print("ℹ️ Ya no hay límite gratuito para convertir archivos.")
    }
    
    func getRemainingConversions() -> Int {
        // No hay límite gratuito, esta función ya no es necesaria
        return -1 // Indica unlimited
    }
    
    // Función adicional para obtener información detallada del estado
    func getConversionStatus() -> (count: Int, remaining: Int, isUnlimited: Bool, canConvert: Bool) {
        let remaining = getRemainingConversions()
        let canConvert = self.canConvert()
        
        return (
            count: 0, // No hay contador
            remaining: remaining,
            isUnlimited: true, // Siempre es unlimited
            canConvert: canConvert
        )
    }
}

enum SimpleConversionError: LocalizedError {
    case limitReached
    case zipCreationFailed
    case tnefParsingFailed
    case noWritePermission
    case noFilesToAdd
    
    var errorDescription: String? {
        switch self {
        case .limitReached:
            return "Has alcanzado el límite de 10 conversiones gratuitas. Actualiza a Unlimited para conversiones ilimitadas."
        case .zipCreationFailed:
            return "No se pudo crear el archivo ZIP. Verifica que tienes permisos de escritura."
        case .tnefParsingFailed:
            return "No se pudo parsear el archivo TNEF. Verifica que el archivo sea válido."
        case .noWritePermission:
            return "No se pudieron crear archivos temporales. Verifica que la aplicación tiene permisos de escritura en el directorio de la aplicación."
        case .noFilesToAdd:
            return "No se pudieron añadir archivos al archivo ZIP. El archivo TNEF parece estar vacío o no contiene archivos adjuntos."
        }
    }
}
