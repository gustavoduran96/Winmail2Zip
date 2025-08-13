//
//  ConversionStatus.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import Foundation

enum ConversionStatus: String, Equatable, CaseIterable, Codable {
    
    // MARK: - Cases
    case idle           // Estado inicial, sin archivo seleccionado
    case fileSelected    // Archivo seleccionado, listo para convertir
    case validating     // Validando archivo
    case uploading      // Subiendo archivo a la API
    case converting     // API procesando el archivo
    case downloading    // Descargando archivo convertido
    case completed      // Conversión completada exitosamente
    case failed         // Conversión falló
    case cancelled      // Conversión cancelada por el usuario
    
    // MARK: - Computed Properties
    
    /// Descripción del estado para mostrar al usuario
    var description: String {
        switch self {
        case .idle:
            return "Selecciona un archivo winmail.dat para convertir"
        case .fileSelected:
            return "Archivo seleccionado, listo para convertir"
        case .validating:
            return "Validando archivo..."
        case .uploading:
            return "Subiendo archivo..."
        case .converting:
            return "Convirtiendo archivo..."
        case .downloading:
            return "Descargando archivo convertido..."
        case .completed:
            return "Conversión completada exitosamente"
        case .failed:
            return "La conversión falló"
        case .cancelled:
            return "Conversión cancelada"
        }
    }
    
    /// Descripción corta del estado
    var shortDescription: String {
        switch self {
        case .idle:
            return "Sin archivo"
        case .fileSelected:
            return "Archivo listo"
        case .validating:
            return "Validando"
        case .uploading:
            return "Subiendo"
        case .converting:
            return "Convirtiendo"
        case .downloading:
            return "Descargando"
        case .completed:
            return "Completado"
        case .failed:
            return "Falló"
        case .cancelled:
            return "Cancelado"
        }
    }
    
    /// Indica si el estado es de progreso
    var isProgress: Bool {
        switch self {
        case .validating, .uploading, .converting, .downloading:
            return true
        default:
            return false
        }
    }
    
    /// Indica si el estado es final
    var isFinal: Bool {
        switch self {
        case .completed, .failed, .cancelled:
            return true
        default:
            return false
        }
    }
    
    /// Indica si se puede cancelar la operación
    var canCancel: Bool {
        switch self {
        case .validating, .uploading, .converting, .downloading:
            return true
        default:
            return false
        }
    }
    
    /// Indica si se puede seleccionar un nuevo archivo
    var canSelectFile: Bool {
        switch self {
        case .idle, .completed, .failed, .cancelled:
            return true
        default:
            return false
        }
    }
    
    /// Indica si se puede iniciar la conversión
    var canStartConversion: Bool {
        return self == .fileSelected
    }
    
    /// Indica si se puede descargar el resultado
    var canDownload: Bool {
        return self == .completed
    }
    
    /// Color del estado para la UI
    var color: String {
        switch self {
        case .idle:
            return "secondary"
        case .fileSelected:
            return "blue"
        case .validating, .uploading, .converting, .downloading:
            return "orange"
        case .completed:
            return "green"
        case .failed:
            return "red"
        case .cancelled:
            return "gray"
        }
    }
    
    /// Icono del estado para la UI
    var icon: String {
        switch self {
        case .idle:
            return "doc.text"
        case .fileSelected:
            return "doc.badge.plus"
        case .validating:
            return "checkmark.circle"
        case .uploading:
            return "arrow.up.circle"
        case .converting:
            return "gear"
        case .downloading:
            return "arrow.down.circle"
        case .completed:
            return "checkmark.circle.fill"
        case .failed:
            return "xmark.circle.fill"
        case .cancelled:
            return "stop.circle.fill"
        }
    }
}

// MARK: - Extensions

extension ConversionStatus {
    
    /// Transiciones válidas desde el estado actual
    var validTransitions: [ConversionStatus] {
        switch self {
        case .idle:
            return [.fileSelected]
        case .fileSelected:
            return [.validating, .idle]
        case .validating:
            return [.uploading, .failed, .cancelled]
        case .uploading:
            return [.converting, .failed, .cancelled]
        case .converting:
            return [.downloading, .failed, .cancelled]
        case .downloading:
            return [.completed, .failed, .cancelled]
        case .completed:
            return [.idle]
        case .failed:
            return [.idle]
        case .cancelled:
            return [.idle]
        }
    }
    
    /// Verifica si una transición es válida
    /// - Parameter newStatus: Nuevo estado
    /// - Returns: Verdadero si la transición es válida
    func canTransition(to newStatus: ConversionStatus) -> Bool {
        return validTransitions.contains(newStatus)
    }
}
