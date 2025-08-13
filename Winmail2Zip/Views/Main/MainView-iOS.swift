//
//  MainView-iOS.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import SwiftUI

struct MainViewiOS: View {
    
    // MARK: - Properties
    @StateObject private var viewModel = MainViewModel()
    @State private var showFilePicker = false
    @State private var showErrorAlert = false
    @State private var showSettings = false
    @State private var showHelp = false
    
    // MARK: - Computed Properties
    
    private var backgroundColor: Color {
        #if os(iOS) || os(visionOS)
        return Color(.systemGray6)
        #else
        return Color(.windowBackgroundColor)
        #endif
    }
    
    private var leadingToolbarPlacement: ToolbarItemPlacement {
        #if os(iOS) || os(visionOS)
        return .navigationBarLeading
        #else
        return .navigation
        #endif
    }
    
    private var trailingToolbarPlacement: ToolbarItemPlacement {
        #if os(iOS) || os(visionOS)
        return .navigationBarTrailing
        #else
        return .primaryAction
        #endif
    }
    
    // MARK: - Body
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {
                    // Header
                    headerSection
                    
                    // Main Content
                    mainContentSection
                    
                    // Action Buttons
                    actionButtonsSection
                    
                    Spacer(minLength: 20)
                }
                .padding(.horizontal, 16)
                .padding(.top, 16)
            }
            .navigationTitle("Winmail2Zip")
            #if os(iOS) || os(visionOS)
            .navigationBarTitleDisplayMode(.large)
            #endif
            .toolbar {
                ToolbarItem(placement: leadingToolbarPlacement) {
                    Button(action: { showHelp = true }) {
                        Image(systemName: "questionmark.circle")
                            .foregroundColor(.blue)
                    }
                }
                
                                ToolbarItem(placement: trailingToolbarPlacement) {
                    HStack(spacing: 16) {
                        Button(action: { viewModel.checkAPIConnectivity() }) {
                            Image(systemName: "wifi")
                                .foregroundColor(.blue)
                        }

                        Button(action: { showSettings = true }) {
                            Image(systemName: "gear")
                                .foregroundColor(.blue)
                        }
                    }
                }
            }
        }
        #if os(iOS) || os(visionOS)
        .navigationViewStyle(StackNavigationViewStyle())
        #endif
        .onAppear {
            viewModel.checkAPIConnectivity()
        }
        .alert("Error", isPresented: $showErrorAlert) {
            Button("OK") {
                viewModel.showError = false
            }
        } message: {
            Text(viewModel.errorMessage ?? "Error desconocido")
        }
        .onChange(of: viewModel.showError) { showError in
            showErrorAlert = showError
        }
        .sheet(isPresented: $showSettings) {
            SettingsView.modal()
        }
        .sheet(isPresented: $showHelp) {
            HelpView.modal()
        }
        #if os(iOS) || os(visionOS)
        .sheet(isPresented: $showFilePicker) {
            FilePickerView(
                allowedExtensions: ["dat"],
                maxFileSize: 100 * 1024 * 1024
            ) { url in
                viewModel.selectFile(url: url)
            }
        }
        #endif
    }
    
    // MARK: - Header Section
    private var headerSection: some View {
        VStack(spacing: 12) {
            // App Icon
            Image(systemName: "doc.text.fill")
                .font(.system(size: 48))
                .foregroundColor(.blue)
            
            // App Title
            Text("Winmail2Zip")
                .font(.title)
                .fontWeight(.bold)
            
            // App Description
            Text("Convierte archivos winmail.dat a ZIP")
                .font(.subheadline)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
    }
    
    // MARK: - Main Content Section
    private var mainContentSection: some View {
        VStack(spacing: 16) {
            // Status Indicator
            StatusIndicator(status: viewModel.currentStatus, size: .medium)
            
            // File Information
            if let file = viewModel.selectedFile {
                fileInfoCard(file: file)
            }
            
            // Progress Section
            if viewModel.currentStatus.isProgress {
                progressSection
            }
            
            // Result Section
            if let result = viewModel.conversionResult {
                resultSection(result: result)
            }
            
            // File Drop Zone (when no file selected)
            if viewModel.currentStatus == .idle {
                FileDropZone.datFileDropZone { url in
                    viewModel.selectFile(url: url)
                }
                .frame(height: 160)
            }
        }
    }
    
    // MARK: - File Info Card
    private func fileInfoCard(file: FileInfo) -> some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: "doc.text")
                    .font(.title3)
                    .foregroundColor(.blue)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(file.name)
                        .font(.headline)
                        .lineLimit(2)
                    
                    Text("Tamaño: \(file.formattedSize)")
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Button(action: {
                    viewModel.resetState()
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title3)
                        .foregroundColor(.gray)
                }
            }
            
            Divider()
            
            HStack {
                Label(file.formattedSize, systemImage: "externaldrive")
                Spacer()
                Label(file.formattedModificationDate, systemImage: "calendar")
            }
            .font(.caption)
            .foregroundColor(.secondary)
        }
        .padding(16)
        .background(backgroundColor)
        .cornerRadius(12)
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
    
    // MARK: - Progress Section
    private var progressSection: some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: "arrow.triangle.2.circlepath")
                    .font(.title3)
                    .foregroundColor(.blue)
                
                Text("Procesando archivo...")
                    .font(.headline)
                
                Spacer()
            }
            
            ProgressBar(progress: viewModel.progress, style: .default, showPercentage: true)
            
            Text("Por favor espera mientras se procesa tu archivo")
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .padding(16)
        .background(backgroundColor)
        .cornerRadius(12)
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
    
    // MARK: - Result Section
    private func resultSection(result: ConversionResult) -> some View {
        VStack(spacing: 12) {
            HStack {
                Image(systemName: result.isSuccessful ? "checkmark.circle.fill" : "xmark.circle.fill")
                    .font(.title3)
                    .foregroundColor(result.isSuccessful ? .green : .red)
                
                Text(result.isSuccessful ? "Conversión completada" : "Error en la conversión")
                    .font(.headline)
                
                Spacer()
            }
            
            if result.isSuccessful {
                VStack(spacing: 8) {
                    Text("Tu archivo ZIP está listo para descargar")
                        .font(.body)
                        .foregroundColor(.secondary)
                    
                    Button(action: {
                        viewModel.downloadConvertedFile()
                    }) {
                        HStack {
                            Image(systemName: "arrow.down.circle.fill")
                            Text("Descargar ZIP")
                        }
                        .font(.headline)
                        .foregroundColor(.white)
                        .padding(.horizontal, 20)
                        .padding(.vertical, 12)
                        .background(Color.blue)
                        .cornerRadius(10)
                    }
                }
            } else {
                VStack(spacing: 8) {
                    Text(result.localizedErrorMessage)
                        .font(.body)
                        .foregroundColor(.secondary)
                        .multilineTextAlignment(.center)
                    
                    Button(action: {
                        viewModel.resetState()
                    }) {
                        Text("Intentar de nuevo")
                            .font(.headline)
                            .foregroundColor(.white)
                            .padding(.horizontal, 20)
                            .padding(.vertical, 12)
                            .background(Color.blue)
                            .cornerRadius(10)
                    }
                }
            }
        }
        .padding(16)
        .background(backgroundColor)
        .cornerRadius(12)
        .padding(.horizontal, 16)
        .padding(.vertical, 12)
    }
    
    // MARK: - Action Buttons Section
    private var actionButtonsSection: some View {
        VStack(spacing: 12) {
            // File Selection Button
            if viewModel.canSelectFile {
                CustomButton.primary("Seleccionar Archivo", icon: "doc.badge.plus") {
                    showFilePicker = true
                }
            }
            
            // Conversion Button
            if viewModel.canStartConversion {
                CustomButton.success("Convertir a ZIP", icon: "arrow.triangle.2.circlepath") {
                    viewModel.startConversion()
                }
            }
            
            // Cancel Button
            if viewModel.canCancel {
                CustomButton.danger("Cancelar", icon: "stop.circle") {
                    viewModel.cancelOperation()
                }
            }
            
            // Download Button
            if viewModel.canDownload {
                CustomButton.success("Descargar Resultado", icon: "arrow.down.circle") {
                    viewModel.downloadConvertedFile()
                }
            }
        }
    }
}

// MARK: - Previews

#Preview("MainView iOS - Light Theme") {
    MainViewiOS()
        .preferredColorScheme(.light)
}

#Preview("MainView iOS - Dark Theme") {
    MainViewiOS()
        .preferredColorScheme(.dark)
}

// MARK: - Extensions

extension MainViewiOS {
    
    /// Vista principal para iOS
    static func main() -> some View {
        MainViewiOS()
    }
}
