//
//  FileManagerService.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import Foundation
import SwiftUI
import Combine
import UniformTypeIdentifiers

#if os(iOS) || os(visionOS)
import UIKit
#elseif os(macOS)
import AppKit
#endif

enum FileError: Error, LocalizedError {
    case fileNotFound
    case fileTooLarge
    case unsupportedFormat
    case accessDenied
    case saveFailed
    case invalidFile
    
    var errorDescription: String? {
        switch self {
        case .fileNotFound:
            return "Archivo no encontrado"
        case .fileTooLarge:
            return "El archivo es demasiado grande"
        case .unsupportedFormat:
            return "Formato de archivo no soportado"
        case .accessDenied:
            return "Acceso denegado al archivo"
        case .saveFailed:
            return "Error al guardar el archivo"
        case .invalidFile:
            return "Archivo inválido"
        }
    }
}

class FileManagerService: ObservableObject {
    
    // MARK: - Properties
    private let fileManager = FileManager.default
    private let supportedExtensions = AppConstants.supportedExtensions
    private let maxFileSize = AppConstants.maxFileSize
    
    // MARK: - Public Methods
    
    /// Valida si un archivo es válido para conversión
    /// - Parameter url: URL del archivo a validar
    /// - Returns: Resultado de la validación
    func validateFile(at url: URL) -> Result<Void, FileError> {
        // Verificar que el archivo existe
        guard fileManager.fileExists(atPath: url.path) else {
            return .failure(.fileNotFound)
        }
        
        // Verificar la extensión del archivo
        let fileExtension = url.pathExtension.lowercased()
        guard supportedExtensions.contains(fileExtension) else {
            return .failure(.unsupportedFormat)
        }
        
        // Verificar el tamaño del archivo
        do {
            let attributes = try fileManager.attributesOfItem(atPath: url.path)
            if let fileSize = attributes[.size] as? Int64, fileSize > maxFileSize {
                return .failure(.fileTooLarge)
            }
        } catch {
            return .failure(.accessDenied)
        }
        
        return .success(())
    }
    
    /// Obtiene información del archivo
    /// - Parameter url: URL del archivo
    /// - Returns: Información del archivo o error
    func getFileInfo(at url: URL) -> Result<FileInfo, FileError> {
        let validationResult = validateFile(at: url)
        guard case .success = validationResult else {
            if case .failure(let error) = validationResult {
                return .failure(error)
            }
            return .failure(.unsupportedFormat)
        }
        
        do {
            let attributes = try fileManager.attributesOfItem(atPath: url.path)
            let fileSize = attributes[.size] as? Int64 ?? 0
            let creationDate = attributes[.creationDate] as? Date
            let modificationDate = attributes[.modificationDate] as? Date
            
            let fileInfo = FileInfo(
                name: url.lastPathComponent,
                size: fileSize,
                path: url.path,
                creationDate: creationDate,
                modificationDate: modificationDate,
                fileExtension: url.pathExtension.lowercased()
            )
            
            return .success(fileInfo)
        } catch {
            return .failure(.accessDenied)
        }
    }
    
    /// Guarda un archivo en el directorio de documentos
    /// - Parameters:
    ///   - data: Datos del archivo
    ///   - fileName: Nombre del archivo
    /// - Returns: URL del archivo guardado o error
    func saveFile(data: Data, fileName: String) -> Result<URL, FileError> {
        guard let documentsDirectory = fileManager.urls(for: .documentDirectory, in: .userDomainMask).first else {
            return .failure(.saveFailed)
        }
        
        let fileURL = documentsDirectory.appendingPathComponent(fileName)
        
        do {
            try data.write(to: fileURL)
            return .success(fileURL)
        } catch {
            return .failure(.saveFailed)
        }
    }
    
    /// Obtiene el directorio temporal para archivos
    /// - Returns: URL del directorio temporal
    func getTemporaryDirectory() -> URL {
        return fileManager.temporaryDirectory
    }
    
    /// Limpia archivos temporales
    func cleanTemporaryFiles() {
        let tempDirectory = getTemporaryDirectory()
        
        do {
            let tempFiles = try fileManager.contentsOfDirectory(at: tempDirectory, includingPropertiesForKeys: nil)
            for fileURL in tempFiles {
                try? fileManager.removeItem(at: fileURL)
            }
        } catch {
            print("Error limpiando archivos temporales: \(error)")
        }
    }
    
    /// Copia un archivo a una nueva ubicación
    /// - Parameters:
    ///   - sourceURL: URL del archivo origen
    ///   - destinationURL: URL del archivo destino
    /// - Returns: Resultado de la operación
    func copyFile(from sourceURL: URL, to destinationURL: URL) -> Result<Void, FileError> {
        do {
            try fileManager.copyItem(at: sourceURL, to: destinationURL)
            return .success(())
        } catch {
            return .failure(.saveFailed)
        }
    }
    
    /// Mueve un archivo a una nueva ubicación
    /// - Parameters:
    ///   - sourceURL: URL del archivo origen
    ///   - destinationURL: URL del archivo destino
    /// - Returns: Resultado de la operación
    func moveFile(from sourceURL: URL, to destinationURL: URL) -> Result<Void, FileError> {
        do {
            try fileManager.moveItem(at: sourceURL, to: destinationURL)
            return .success(())
        } catch {
            return .failure(.saveFailed)
        }
    }
    
    /// Elimina un archivo
    /// - Parameter url: URL del archivo a eliminar
    /// - Returns: Resultado de la operación
    func deleteFile(at url: URL) -> Result<Void, FileError> {
        do {
            try fileManager.removeItem(at: url)
            return .success(())
        } catch {
            return .failure(.accessDenied)
        }
    }
}

// MARK: - Platform Specific Extensions

#if os(iOS) || os(visionOS)
extension FileManagerService {
    
    /// Abre el selector de archivos de iOS
    /// - Parameter completion: Closure con el resultado
    func openFilePicker(completion: @escaping (Result<URL, FileError>) -> Void) {
        // Esta funcionalidad se implementará en la vista usando DocumentPicker
        // Por ahora solo es un placeholder
        completion(.failure(.fileNotFound))
    }
}

#elseif os(macOS)
extension FileManagerService {
    
    /// Abre el selector de archivos de macOS
    /// - Parameter completion: Closure con el resultado
    func openFilePicker(completion: @escaping (Result<URL, FileError>) -> Void) {
        let openPanel = NSOpenPanel()
        openPanel.allowsMultipleSelection = false
        openPanel.canChooseDirectories = false
        openPanel.canChooseFiles = true
        openPanel.allowedContentTypes = [UTType.data]
        openPanel.message = "Selecciona un archivo winmail.dat"
        openPanel.prompt = "Seleccionar"
        
        openPanel.begin { response in
            if response == .OK, let url = openPanel.url {
                completion(.success(url))
            } else {
                completion(.failure(.fileNotFound))
            }
        }
    }
    
    /// Verifica si el archivo puede ser arrastrado y soltado
    /// - Parameter url: URL del archivo
    /// - Returns: Verdadero si es válido para drag & drop
    func isValidForDragAndDrop(url: URL) -> Bool {
        switch validateFile(at: url) {
        case .success:
            return true
        case .failure:
            return false
        }
    }
}
#endif
