//
//  MainViewModel.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import Foundation
import Combine
import SwiftUI

@MainActor
class MainViewModel: ObservableObject {
    
    // MARK: - Published Properties
    @Published var currentStatus: ConversionStatus = .idle
    @Published var selectedFile: FileInfo?
    @Published var conversionResult: ConversionResult?
    @Published var progress: Double = 0.0
    @Published var errorMessage: String?
    @Published var showError: Bool = false
    
    // MARK: - Private Properties
    private let networkService = NetworkService()
    private let fileManagerService = FileManagerService()
    private var cancellables = Set<AnyCancellable>()
    private var conversionStartTime: Date?
    
    // MARK: - Computed Properties
    
    /// Indica si se puede seleccionar un archivo
    var canSelectFile: Bool {
        return currentStatus.canSelectFile
    }
    
    /// Indica si se puede iniciar la conversión
    var canStartConversion: Bool {
        return currentStatus.canStartConversion
    }
    
    /// Indica si se puede cancelar la operación
    var canCancel: Bool {
        return currentStatus.canCancel
    }
    
    /// Indica si se puede descargar el resultado
    var canDownload: Bool {
        return currentStatus.canDownload
    }
    
    /// Descripción del estado actual
    var statusDescription: String {
        return currentStatus.description
    }
    
    /// Icono del estado actual
    var statusIcon: String {
        return currentStatus.icon
    }
    
    /// Color del estado actual
    var statusColor: String {
        return currentStatus.color
    }
    
    // MARK: - Public Methods
    
    /// Selecciona un archivo para conversión
    /// - Parameter url: URL del archivo seleccionado
    func selectFile(url: URL) {
        print("MainViewModel.selectFile called with URL: \(url)")
        
        // Validar el archivo
        let validationResult = fileManagerService.validateFile(at: url)
        print("Validation result: \(validationResult)")
        
        switch validationResult {
        case .success:
            // Obtener información del archivo
            let fileInfoResult = fileManagerService.getFileInfo(at: url)
            print("File info result: \(fileInfoResult)")
            
            switch fileInfoResult {
            case .success(let fileInfo):
                print("File info obtained successfully: \(fileInfo)")
                selectedFile = fileInfo
                currentStatus = .fileSelected
                errorMessage = nil
                showError = false
                
            case .failure(let error):
                print("Error getting file info: \(error)")
                handleError(error)
            }
            
        case .failure(let error):
            print("Error validating file: \(error)")
            handleError(error)
        }
    }
    
    /// Inicia el proceso de conversión
    func startConversion() {
        guard let file = selectedFile,
              currentStatus.canStartConversion else {
            return
        }
        
        conversionStartTime = Date()
        currentStatus = .validating
        progress = 0.0
        errorMessage = nil
        showError = false
        
        // Validar archivo antes de enviar
        let validationResult = fileManagerService.validateFile(at: file.url)
        
        switch validationResult {
        case .success:
            uploadFile(file)
            
        case .failure(let error):
            handleError(error)
        }
    }
    
    /// Cancela la operación en curso
    func cancelOperation() {
        guard currentStatus.canCancel else { return }
        
        // Cancelar operaciones de red
        networkService.cancelAllRequests()
        
        // Limpiar archivos temporales
        fileManagerService.cleanTemporaryFiles()
        
        // Actualizar estado
        let endTime = Date()
        if let startTime = conversionStartTime {
            conversionResult = ConversionResult.cancelled(
                inputFile: selectedFile!,
                startTime: startTime,
                endTime: endTime
            )
        }
        
        currentStatus = .cancelled
        progress = 0.0
        conversionStartTime = nil
    }
    
    /// Descarga el archivo convertido
    func downloadConvertedFile() {
        guard let result = conversionResult,
              result.isSuccessful,
              let outputFile = result.outputFile else {
            return
        }
        
        // En macOS, abrir el archivo en Finder
        #if os(macOS)
        NSWorkspace.shared.selectFile(outputFile.path, inFileViewerRootedAtPath: "")
        #endif
        
        // En iOS/iPadOS, compartir el archivo
        #if os(iOS) || os(visionOS)
        // Esta funcionalidad se implementará en la vista
        #endif
    }
    
    /// Limpia el estado y permite seleccionar un nuevo archivo
    func resetState() {
        selectedFile = nil
        conversionResult = nil
        currentStatus = .idle
        progress = 0.0
        errorMessage = nil
        showError = false
        conversionStartTime = nil
        
        // Limpiar archivos temporales
        fileManagerService.cleanTemporaryFiles()
    }
    
    /// Verifica la conectividad con la API
    func checkAPIConnectivity() {
        networkService.checkAPIConnectivity()
            .receive(on: DispatchQueue.main)
            .sink(
                receiveCompletion: { completion in
                    if case .failure(let error) = completion {
                        self.handleError(error)
                    }
                },
                receiveValue: { isConnected in
                    if !isConnected {
                        self.errorMessage = "No se puede conectar con el servidor"
                        self.showError = true
                    }
                }
            )
            .store(in: &cancellables)
    }
    
    // MARK: - Private Methods
    
    private func uploadFile(_ file: FileInfo) {
        currentStatus = .uploading
        progress = 0.1
        
        networkService.convertWinmailToZip(fileURL: file.url) { [weak self] progressValue in
            Task { @MainActor in
                self?.progress = 0.1 + (progressValue * 0.4) // Upload: 10% - 50%
            }
        }
        .receive(on: DispatchQueue.main)
        .sink(
            receiveCompletion: { [weak self] completion in
                if case .failure(let error) = completion {
                    self?.handleError(error)
                }
            },
            receiveValue: { [weak self] data in
                self?.handleConversionSuccess(data: data, file: file)
            }
        )
        .store(in: &cancellables)
    }
    
    private func handleConversionSuccess(data: Data, file: FileInfo) {
        currentStatus = .downloading
        progress = 0.9
        
        // Guardar el archivo convertido
        let outputFileName = file.name.replacingOccurrences(of: ".dat", with: ".zip")
        let saveResult = fileManagerService.saveFile(data: data, fileName: outputFileName)
        
        switch saveResult {
        case .success(let outputURL):
            // Crear FileInfo para el archivo de salida
            if let outputFileInfo = FileInfo(url: outputURL) {
                let endTime = Date()
                conversionResult = ConversionResult.success(
                    inputFile: file,
                    outputFile: outputFileInfo,
                    startTime: conversionStartTime ?? Date(),
                    endTime: endTime
                )
                
                currentStatus = .completed
                progress = 1.0
            } else {
                handleError(FileError.saveFailed)
            }
            
        case .failure(let error):
            handleError(error)
        }
        
        conversionStartTime = nil
    }
    
    private func handleError(_ error: Error) {
        let endTime = Date()
        
        if let file = selectedFile, let startTime = conversionStartTime {
            conversionResult = ConversionResult.failure(
                inputFile: file,
                errorMessage: error.localizedDescription,
                startTime: startTime,
                endTime: endTime
            )
        }
        
        currentStatus = .failed
        progress = 0.0
        errorMessage = error.localizedDescription
        showError = true
        conversionStartTime = nil
    }
    
    // MARK: - Lifecycle
    
    deinit {
        cancellables.forEach { $0.cancel() }
        fileManagerService.cleanTemporaryFiles()
    }
}

// MARK: - Extensions

extension MainViewModel {
    
    /// Formatea el tamaño del archivo seleccionado
    var formattedFileSize: String {
        guard let file = selectedFile else { return "" }
        return file.formattedSize
    }
    
    /// Formatea la fecha de modificación del archivo
    var formattedFileDate: String {
        guard let file = selectedFile else { return "" }
        return file.formattedModificationDate
    }
    
    /// Indica si hay un archivo seleccionado
    var hasSelectedFile: Bool {
        return selectedFile != nil
    }
    
    /// Indica si la conversión está en progreso
    var isConverting: Bool {
        return currentStatus.isProgress
    }
    
    /// Indica si la conversión está completada
    var isCompleted: Bool {
        return currentStatus == .completed
    }
    
    /// Indica si hay un error
    var hasError: Bool {
        return currentStatus == .failed
    }
}
