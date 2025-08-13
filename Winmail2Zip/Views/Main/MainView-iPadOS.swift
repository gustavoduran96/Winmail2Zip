//
//  MainView-iPadOS.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

#if os(iOS) && targetEnvironment(macCatalyst)
import SwiftUI

struct MainViewiPadOS: View {
    
    // MARK: - Properties
    @StateObject private var viewModel = MainViewModel()
    @State private var showFilePicker = false
    @State private var showErrorAlert = false
    @State private var showSettings = false
    @State private var showHelp = false
    @State private var showPrivacy = false
    @State private var selectedSidebarItem: SidebarItem? = .main
    
    // MARK: - Computed Properties
    
    private var backgroundColor: Color {
        #if os(iOS) || os(visionOS)
        return Color(.systemGray6)
        #else
        return Color(.windowBackgroundColor)
        #endif
    }
    
    private var toolbarPlacement: ToolbarItemPlacement {
        #if os(iOS) || os(visionOS)
        return .navigationBarTrailing
        #else
        return .primaryAction
        #endif
    }
    
    // MARK: - Body
    var body: some View {
        NavigationSplitView {
            // Sidebar
            sidebar
        } content: {
            // Content Area
            contentArea
        } detail: {
            // Detail Area
            detailArea
        }
        .navigationSplitViewStyle(.balanced)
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
        .sheet(isPresented: $showPrivacy) {
            PrivacyView.modal()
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
    
    // MARK: - Sidebar
    private var sidebar: some View {
        List(selection: $selectedSidebarItem) {
            Section("Principal") {
                NavigationLink(value: SidebarItem.main) {
                    Label("Conversión", systemImage: "arrow.triangle.2.circlepath")
                }
                
                NavigationLink(value: SidebarItem.history) {
                    Label("Historial", systemImage: "clock")
                }
            }
            
            Section("Configuración") {
                NavigationLink(value: SidebarItem.settings) {
                    Label("Configuración", systemImage: "gear")
                }
                
                NavigationLink(value: SidebarItem.help) {
                    Label("Ayuda", systemImage: "questionmark.circle")
                }
                
                NavigationLink(value: SidebarItem.privacy) {
                    Label("Privacidad", systemImage: "lock.shield")
                }
            }
        }
        .navigationTitle("Winmail2Zip")
        #if os(iOS) || os(visionOS)
        .navigationBarTitleDisplayMode(.large)
        #endif
    }
    
    // MARK: - Content Area
    private var contentArea: some View {
        Group {
            switch selectedSidebarItem {
            case .main:
                mainConversionView
            case .history:
                historyView
            case .settings:
                SettingsView.navigation()
            case .help:
                HelpView.navigation()
            case .privacy:
                PrivacyView.navigation()
            case .none:
                mainConversionView
            }
        }
        .navigationTitle(navigationTitle)
        #if os(iOS) || os(visionOS)
        .navigationBarTitleDisplayMode(.large)
        #endif
        .toolbar {
            ToolbarItem(placement: toolbarPlacement) {
                HStack(spacing: 16) {
                    Button(action: { viewModel.checkAPIConnectivity() }) {
                        Image(systemName: "wifi")
                            .foregroundColor(.blue)
                    }
                    
                    if selectedSidebarItem == .main {
                        Button(action: { showFilePicker = true }) {
                            Image(systemName: "doc.badge.plus")
                                .foregroundColor(.blue)
                        }
                    }
                }
            }
        }
    }
    
    // MARK: - Detail Area
    private var detailArea: some View {
        Group {
            if selectedSidebarItem == .main {
                mainDetailView
            } else {
                Text("Selecciona un elemento para ver los detalles")
                    .font(.title2)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .navigationTitle("Detalles")
        #if os(iOS) || os(visionOS)
        .navigationBarTitleDisplayMode(.inline)
        #endif
    }
    
    // MARK: - Main Conversion View
    private var mainConversionView: some View {
        ScrollView {
            VStack(spacing: 24) {
                // Header
                headerSection
                
                // Status and Progress
                statusProgressSection
                
                // File Information
                if let file = viewModel.selectedFile {
                    fileInfoCard(file: file)
                }
                
                // Action Buttons
                actionButtonsSection
            }
            .padding(.horizontal, 24)
            .padding(.vertical, 20)
        }
    }
    
    // MARK: - Main Detail View
    private var mainDetailView: some View {
        Group {
            if let file = viewModel.selectedFile {
                fileDetailView(file: file)
            } else if viewModel.currentStatus == .idle {
                FileDropZone.datFileDropZone { url in
                    viewModel.selectFile(url: url)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(40)
            } else if viewModel.currentStatus.isProgress {
                progressDetailView
            } else if let result = viewModel.conversionResult {
                resultDetailView(result: result)
            } else {
                Text("Selecciona un archivo para comenzar")
                    .font(.title2)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }
    
    // MARK: - Header Section
    private var headerSection: some View {
        VStack(spacing: 16) {
            Image(systemName: "doc.text.fill")
                .font(.system(size: 60))
                .foregroundColor(.blue)
            
            Text("Winmail2Zip")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Convierte archivos winmail.dat a ZIP")
                .font(.title2)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
    }
    
    // MARK: - Status and Progress Section
    private var statusProgressSection: some View {
        VStack(spacing: 16) {
            StatusIndicator(status: viewModel.currentStatus, size: .large)
            
            if viewModel.currentStatus.isProgress {
                ProgressBar(
                    progress: viewModel.progress,
                    style: .default,
                    showPercentage: true
                )
                
                Text(viewModel.statusDescription)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(20)
        .background(backgroundColor)
        .cornerRadius(12)
    }
    
    // MARK: - File Info Card
    private func fileInfoCard(file: FileInfo) -> some View {
        VStack(spacing: 16) {
            HStack {
                Image(systemName: "doc.text")
                    .font(.title2)
                    .foregroundColor(.blue)
                
                VStack(alignment: .leading, spacing: 6) {
                    Text(file.name)
                        .font(.title3)
                        .fontWeight(.semibold)
                    
                    Text("Tamaño: \(file.formattedSize)")
                        .font(.body)
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                Button(action: {
                    viewModel.resetState()
                }) {
                    Image(systemName: "xmark.circle.fill")
                        .font(.title2)
                        .foregroundColor(.gray)
                }
            }
            
            Divider()
            
            HStack {
                Label(file.formattedSize, systemImage: "externaldrive")
                Spacer()
                Label(file.formattedModificationDate, systemImage: "calendar")
            }
            .font(.body)
            .foregroundColor(.secondary)
        }
        .padding(20)
        .background(backgroundColor)
        .cornerRadius(12)
    }
    
    // MARK: - File Detail View
    private func fileDetailView(file: FileInfo) -> some View {
        ScrollView {
            VStack(spacing: 20) {
                // File Icon
                Image(systemName: "doc.text.fill")
                    .font(.system(size: 80))
                    .foregroundColor(.blue)
                
                // File Name
                Text(file.name)
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                // File Details
                VStack(spacing: 16) {
                    detailRow(title: "Tamaño", value: file.formattedSize, icon: "externaldrive")
                    detailRow(title: "Extensión", value: file.fileExtension, icon: "doc.text")
                    detailRow(title: "Fecha de creación", value: file.formattedCreationDate, icon: "calendar.badge.plus")
                    detailRow(title: "Última modificación", value: file.formattedModificationDate, icon: "calendar")
                    detailRow(title: "Ruta", value: file.path, icon: "folder")
                }
                .padding(20)
                .background(backgroundColor)
                .cornerRadius(12)
                
                // Validation Status
                HStack {
                    Image(systemName: file.isValidForConversion ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .foregroundColor(file.isValidForConversion ? .green : .red)
                    
                    Text(file.isValidForConversion ? "Archivo válido para conversión" : "Archivo no válido")
                        .foregroundColor(file.isValidForConversion ? .green : .red)
                }
                .font(.headline)
            }
            .padding(24)
        }
    }
    
    // MARK: - Progress Detail View
    private var progressDetailView: some View {
        VStack(spacing: 24) {
            // Progress Icon
            Image(systemName: "arrow.triangle.2.circlepath")
                .font(.system(size: 80))
                .foregroundColor(.orange)
            
            // Progress Status
            Text("Procesando archivo...")
                .font(.title)
                .fontWeight(.bold)
            
            // Progress Bar
            ProgressBar(
                progress: viewModel.progress,
                style: .default,
                showPercentage: true
            )
            .frame(height: 20)
            
            // Status Description
            Text(viewModel.statusDescription)
                .font(.title3)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
            
            // Cancel Button
            if viewModel.canCancel {
                CustomButton.danger("Cancelar Conversión", icon: "stop.circle") {
                    viewModel.cancelOperation()
                }
            }
        }
        .padding(40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - Result Detail View
    private func resultDetailView(result: ConversionResult) -> some View {
        VStack(spacing: 24) {
            // Result Icon
            Image(systemName: result.isSuccessful ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.system(size: 80))
                .foregroundColor(result.isSuccessful ? .green : .red)
            
            // Result Title
            Text(result.isSuccessful ? "Conversión Completada" : "Conversión Fallida")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(result.isSuccessful ? .green : .red)
            
            // Result Message
            Text(result.resultMessage)
                .font(.title3)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 20)
            
            // Processing Time
            if let processingTime = result.processingTime {
                VStack(spacing: 8) {
                    Text("Tiempo de procesamiento")
                        .font(.headline)
                        .foregroundColor(.secondary)
                    
                    Text(result.formattedProcessingTime)
                        .font(.title2)
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                }
                .padding(20)
                .background(backgroundColor)
                .cornerRadius(12)
            }
            
            // Action Buttons
            HStack(spacing: 16) {
                if result.isSuccessful {
                    CustomButton.success("Descargar ZIP", icon: "arrow.down.circle") {
                        viewModel.downloadConvertedFile()
                    }
                }
                
                CustomButton.secondary("Nuevo Archivo", icon: "plus.circle") {
                    viewModel.resetState()
                }
            }
        }
        .padding(40)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - History View
    private var historyView: some View {
        VStack {
            Text("Historial de Conversiones")
                .font(.title)
                .fontWeight(.bold)
            
            Text("Aquí se mostrará el historial de conversiones realizadas")
                .font(.body)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - Action Buttons Section
    private var actionButtonsSection: some View {
        VStack(spacing: 16) {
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
    
    // MARK: - Helper Views
    
    private func detailRow(title: String, value: String, icon: String) -> some View {
        HStack(spacing: 16) {
            Image(systemName: icon)
                .font(.body)
                .foregroundColor(.blue)
                .frame(width: 20)
            
            VStack(alignment: .leading, spacing: 4) {
                Text(title)
                    .font(.headline)
                    .foregroundColor(.primary)
                
                Text(value)
                    .font(.body)
                    .foregroundColor(.secondary)
                    .lineLimit(3)
            }
            
            Spacer()
        }
    }
    
    // MARK: - Computed Properties
    
    private var navigationTitle: String {
        switch selectedSidebarItem {
        case .main:
            return "Conversión"
        case .history:
            return "Historial"
        case .settings:
            return "Configuración"
        case .help:
            return "Ayuda"
        case .privacy:
            return "Privacidad"
        default:
            return "Winmail2Zip"
        }
    }
}

// MARK: - Sidebar Items

enum SidebarItem: Hashable {
    case main
    case history
    case settings
    case help
    case privacy
}

// MARK: - Previews

#Preview("MainView iPadOS - Light Theme") {
    MainViewiPadOS()
        .preferredColorScheme(.light)
}

#Preview("MainView iPadOS - Dark Theme") {
    MainViewiPadOS()
        .preferredColorScheme(.dark)
}

// MARK: - Extensions

extension MainViewiPadOS {
    
    /// Vista principal para iPadOS
    static func main() -> some View {
        MainViewiPadOS()
    }
}

#endif
