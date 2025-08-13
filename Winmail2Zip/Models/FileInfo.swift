//
//  FileInfo.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import Foundation

struct FileInfo: Identifiable, Codable {
    
    // MARK: - Properties
    let id = UUID()
    let name: String
    let size: Int64
    let path: String
    let creationDate: Date?
    let modificationDate: Date?
    let fileExtension: String
    
    // MARK: - Computed Properties
    
    /// Tamaño del archivo formateado para mostrar
    var formattedSize: String {
        return ByteCountFormatter.string(fromByteCount: size, countStyle: .file)
    }
    
    /// Fecha de creación formateada
    var formattedCreationDate: String {
        guard let date = creationDate else { return "Desconocida" }
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
    
    /// Fecha de modificación formateada
    var formattedModificationDate: String {
        guard let date = modificationDate else { return "Desconocida" }
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
    
    /// URL del archivo
    var url: URL {
        return URL(fileURLWithPath: path)
    }
    
    /// Verifica si el archivo es válido para conversión
    var isValidForConversion: Bool {
        return fileExtension.lowercased() == "dat"
    }
    
    // MARK: - Initialization
    init(name: String, size: Int64, path: String, creationDate: Date?, modificationDate: Date?, fileExtension: String) {
        self.name = name
        self.size = size
        self.path = path
        self.creationDate = creationDate
        self.modificationDate = modificationDate
        self.fileExtension = fileExtension
    }
    
    // MARK: - Convenience Initializer
    init?(url: URL) {
        let fileManager = FileManager.default
        
        guard fileManager.fileExists(atPath: url.path) else { return nil }
        
        do {
            let attributes = try fileManager.attributesOfItem(atPath: url.path)
            let fileSize = attributes[.size] as? Int64 ?? 0
            let creationDate = attributes[.creationDate] as? Date
            let modificationDate = attributes[.modificationDate] as? Date
            
            self.init(
                name: url.lastPathComponent,
                size: fileSize,
                path: url.path,
                creationDate: creationDate,
                modificationDate: modificationDate,
                fileExtension: url.pathExtension
            )
        } catch {
            return nil
        }
    }
}

// MARK: - Equatable
extension FileInfo: Equatable {
    static func == (lhs: FileInfo, rhs: FileInfo) -> Bool {
        return lhs.id == rhs.id
    }
}

// MARK: - Hashable
extension FileInfo: Hashable {
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
