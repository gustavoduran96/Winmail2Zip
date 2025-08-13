//
//  NetworkService.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import Foundation
import Combine

enum NetworkError: Error, LocalizedError {
    case invalidURL
    case invalidResponse
    case httpError(Int)
    case noData
    case decodingError
    case uploadError
    case timeout
    
    var errorDescription: String? {
        switch self {
        case .invalidURL:
            return "URL inválida"
        case .invalidResponse:
            return "Respuesta inválida del servidor"
        case .httpError(let code):
            return "Error HTTP: \(code)"
        case .noData:
            return "No se recibieron datos"
        case .decodingError:
            return "Error al procesar la respuesta"
        case .uploadError:
            return "Error al subir el archivo"
        case .timeout:
            return "Tiempo de espera agotado"
        }
    }
}

class NetworkService: ObservableObject {
    
    // MARK: - Properties
    private let session: URLSession
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Initialization
    init(session: URLSession = .shared) {
        self.session = session
    }
    
    // MARK: - Public Methods
    
    /// Convierte un archivo winmail.dat a ZIP usando la API de Vercel
    /// - Parameters:
    ///   - fileURL: URL del archivo a convertir
    ///   - progressHandler: Closure para actualizar el progreso
    /// - Returns: Publisher con el resultado de la conversión
    func convertWinmailToZip(
        fileURL: URL,
        progressHandler: @escaping (Double) -> Void
    ) -> AnyPublisher<Data, NetworkError> {
        
        guard let url = URL(string: AppConstants.baseURL + AppConstants.convertEndpoint) else {
            return Fail(error: NetworkError.invalidURL)
                .eraseToAnyPublisher()
        }
        
        // Crear el request multipart/form-data
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.timeoutInterval = AppConstants.apiTimeout
        
        let boundary = UUID().uuidString
        request.setValue("multipart/form-data; boundary=\(boundary)", forHTTPHeaderField: "Content-Type")
        
        // Crear el body del request
        var body = Data()
        
        // Agregar el archivo
        body.append("--\(boundary)\r\n".data(using: .utf8)!)
        body.append("Content-Disposition: form-data; name=\"file\"; filename=\"\(fileURL.lastPathComponent)\"\r\n".data(using: .utf8)!)
        body.append("Content-Type: application/octet-stream\r\n\r\n".data(using: .utf8)!)
        
        do {
            let fileData = try Data(contentsOf: fileURL)
            body.append(fileData)
        } catch {
            return Fail(error: NetworkError.uploadError)
                .eraseToAnyPublisher()
        }
        
        body.append("\r\n--\(boundary)--\r\n".data(using: .utf8)!)
        
        request.httpBody = body
        
        // Realizar la request
        return session.dataTaskPublisher(for: request)
            .tryMap { data, response in
                guard let httpResponse = response as? HTTPURLResponse else {
                    throw NetworkError.invalidResponse
                }
                
                guard (200...299).contains(httpResponse.statusCode) else {
                    throw NetworkError.httpError(httpResponse.statusCode)
                }
                
                guard !data.isEmpty else {
                    throw NetworkError.noData
                }
                
                return data
            }
            .mapError { error in
                if let networkError = error as? NetworkError {
                    return networkError
                } else if error is URLError {
                    return NetworkError.timeout
                } else {
                    return NetworkError.uploadError
                }
            }
            .eraseToAnyPublisher()
    }
    
    /// Descarga un archivo desde una URL
    /// - Parameter url: URL del archivo a descargar
    /// - Returns: Publisher con los datos del archivo
    func downloadFile(from url: URL) -> AnyPublisher<Data, NetworkError> {
        let request = URLRequest(url: url, timeoutInterval: AppConstants.apiTimeout)
        
        return session.dataTaskPublisher(for: request)
            .tryMap { data, response in
                guard let httpResponse = response as? HTTPURLResponse else {
                    throw NetworkError.invalidResponse
                }
                
                guard (200...299).contains(httpResponse.statusCode) else {
                    throw NetworkError.httpError(httpResponse.statusCode)
                }
                
                guard !data.isEmpty else {
                    throw NetworkError.noData
                }
                
                return data
            }
            .mapError { error in
                if let networkError = error as? NetworkError {
                    return networkError
                } else if error is URLError {
                    return NetworkError.timeout
                } else {
                    return NetworkError.uploadError
                }
            }
            .eraseToAnyPublisher()
    }
    
    /// Verifica la conectividad con la API
    /// - Returns: Publisher con el estado de la conexión
    func checkAPIConnectivity() -> AnyPublisher<Bool, NetworkError> {
        guard let url = URL(string: AppConstants.baseURL + "/api/health") else {
            return Fail(error: NetworkError.invalidURL)
                .eraseToAnyPublisher()
        }
        
        let request = URLRequest(url: url, timeoutInterval: 10.0)
        
        return session.dataTaskPublisher(for: request)
            .map { _, response in
                guard let httpResponse = response as? HTTPURLResponse else {
                    return false
                }
                return (200...299).contains(httpResponse.statusCode)
            }
            .mapError { error in
                if let networkError = error as? NetworkError {
                    return networkError
                } else {
                    return NetworkError.timeout
                }
            }
            .eraseToAnyPublisher()
    }
}

// MARK: - Extensions
extension NetworkService {
    
    /// Cancela todas las requests pendientes
    func cancelAllRequests() {
        cancellables.forEach { $0.cancel() }
        cancellables.removeAll()
    }
    
    /// Agrega un cancellable al set
    func storeCancellable<T: Cancellable>(_ cancellable: T) {
        cancellables.insert(AnyCancellable(cancellable))
    }
}
