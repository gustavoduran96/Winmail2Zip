//
//  ConversionResult.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import Foundation

struct ConversionResult: Identifiable, Codable {
    
    // MARK: - Properties
    let id = UUID()
    let inputFile: FileInfo
    let outputFile: FileInfo?
    let status: ConversionStatus
    let startTime: Date
    let endTime: Date?
    let errorMessage: String?
    let processingTime: TimeInterval?
    
    // MARK: - Computed Properties
    
    /// Tiempo de procesamiento formateado
    var formattedProcessingTime: String {
        guard let time = processingTime else { return "N/A" }
        
        if time < 60 {
            return String(format: "%.1f segundos", time)
        } else if time < 3600 {
            let minutes = Int(time / 60)
            let seconds = Int(time.truncatingRemainder(dividingBy: 60))
            return "\(minutes)m \(seconds)s"
        } else {
            let hours = Int(time / 3600)
            let minutes = Int((time.truncatingRemainder(dividingBy: 3600)) / 60)
            return "\(hours)h \(minutes)m"
        }
    }
    
    /// Indica si la conversión fue exitosa
    var isSuccessful: Bool {
        return status == .completed
    }
    
    /// Indica si la conversión falló
    var isFailed: Bool {
        return status == .failed
    }
    
    /// Indica si la conversión fue cancelada
    var isCancelled: Bool {
        return status == .cancelled
    }
    
    /// Mensaje de resultado para mostrar al usuario
    var resultMessage: String {
        switch status {
        case .completed:
            return "Conversión completada exitosamente en \(formattedProcessingTime)"
        case .failed:
            if let errorMessage = errorMessage {
                return "Error: \(errorMessage)"
            } else {
                return "La conversión falló por un error desconocido"
            }
        case .cancelled:
            return "Conversión cancelada por el usuario"
        default:
            return status.description
        }
    }
    
    // MARK: - Initialization
    
    /// Inicializa un resultado de conversión
    /// - Parameters:
    ///   - inputFile: Archivo de entrada
    ///   - outputFile: Archivo de salida (opcional)
    ///   - status: Estado de la conversión
    ///   - startTime: Tiempo de inicio
    ///   - endTime: Tiempo de finalización (opcional)
    ///   - error: Error si falló (opcional)
    init(
        inputFile: FileInfo,
        outputFile: FileInfo? = nil,
        status: ConversionStatus,
        startTime: Date = Date(),
        endTime: Date? = nil,
        errorMessage: String? = nil
    ) {
        self.inputFile = inputFile
        self.outputFile = outputFile
        self.status = status
        self.startTime = startTime
        self.endTime = endTime
        self.errorMessage = errorMessage
        
        // Calcular tiempo de procesamiento
        if let endTime = endTime {
            self.processingTime = endTime.timeIntervalSince(startTime)
        } else {
            self.processingTime = nil
        }
    }
    
    // MARK: - Convenience Initializers
    
    /// Crea un resultado de conversión exitoso
    /// - Parameters:
    ///   - inputFile: Archivo de entrada
    ///   - outputFile: Archivo de salida
    ///   - startTime: Tiempo de inicio
    ///   - endTime: Tiempo de finalización
    /// - Returns: Resultado de conversión exitoso
    static func success(
        inputFile: FileInfo,
        outputFile: FileInfo,
        startTime: Date,
        endTime: Date
    ) -> ConversionResult {
        return ConversionResult(
            inputFile: inputFile,
            outputFile: outputFile,
            status: .completed,
            startTime: startTime,
            endTime: endTime
        )
    }
    
    /// Crea un resultado de conversión fallido
    /// - Parameters:
    ///   - inputFile: Archivo de entrada
    ///   - errorMessage: Mensaje de error que causó el fallo
    ///   - startTime: Tiempo de inicio
    ///   - endTime: Tiempo de finalización
    /// - Returns: Resultado de conversión fallido
    static func failure(
        inputFile: FileInfo,
        errorMessage: String,
        startTime: Date,
        endTime: Date
    ) -> ConversionResult {
        return ConversionResult(
            inputFile: inputFile,
            status: .failed,
            startTime: startTime,
            endTime: endTime,
            errorMessage: errorMessage
        )
    }
    
    /// Crea un resultado de conversión cancelado
    /// - Parameters:
    ///   - inputFile: Archivo de entrada
    ///   - startTime: Tiempo de inicio
    ///   - endTime: Tiempo de finalización
    /// - Returns: Resultado de conversión cancelado
    static func cancelled(
        inputFile: FileInfo,
        startTime: Date,
        endTime: Date
    ) -> ConversionResult {
        return ConversionResult(
            inputFile: inputFile,
            status: .cancelled,
            startTime: startTime,
            endTime: endTime
        )
    }
}

// MARK: - Equatable
extension ConversionResult: Equatable {
    static func == (lhs: ConversionResult, rhs: ConversionResult) -> Bool {
        return lhs.id == rhs.id
    }
}

// MARK: - Hashable
extension ConversionResult: Hashable {
    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

// MARK: - Error Handling
extension ConversionResult {
    
    /// Obtiene el mensaje de error localizado
    var localizedErrorMessage: String {
        return errorMessage ?? "Error desconocido"
    }
    
    /// Obtiene el código de error si está disponible
    var errorCode: String? {
        // Por ahora retornamos nil ya que solo tenemos el mensaje de error
        // En el futuro se puede implementar un sistema de códigos de error
        return nil
    }
}
