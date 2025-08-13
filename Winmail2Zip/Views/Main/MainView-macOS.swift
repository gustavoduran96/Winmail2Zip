//
//  MainView-macOS.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

#if os(macOS)
import SwiftUI
import UniformTypeIdentifiers

struct MainViewmacOS: View {
    
    // MARK: - Properties
    @StateObject private var viewModel = MainViewModel()
    @State private var showFilePicker = false
    @State private var showErrorAlert = false
    @State private var showSettings = false
    @State private var showHelp = false
    @State private var showPrivacy = false
    @State private var selectedTab: TabItem = .conversion
    @State private var windowWidth: CGFloat = 800
    @State private var windowHeight: CGFloat = 600
    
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
        .frame(minWidth: 800, minHeight: 600)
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
        .onChange(of: viewModel.showError) { _, showError in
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
        .fileImporter(
            isPresented: $showFilePicker,
            allowedContentTypes: [UTType(filenameExtension: "dat")!, UTType.data],
            allowsMultipleSelection: false
        ) { result in
            print("File picker result: \(result)")
            switch result {
            case .success(let urls):
                print("Selected URLs: \(urls)")
                if let url = urls.first {
                    print("Processing file: \(url)")
                    viewModel.selectFile(url: url)
                }
            case .failure(let error):
                print("Error selecting file: \(error.localizedDescription)")
                print("Error details: \(error)")
            }
        }
        .toolbar {
            ToolbarItem(placement: .navigation) {
                Button(action: { showFilePicker = true }) {
                    Image(systemName: "doc.badge.plus")
                        .foregroundColor(.blue)
                }
                .help("Seleccionar archivo")
            }
            
            ToolbarItem(placement: .primaryAction) {
                HStack(spacing: 16) {
                    Button(action: { 
                        print("Debug button clicked")
                        showFilePicker = true
                        print("showFilePicker set to: \(showFilePicker)")
                    }) {
                        Image(systemName: "doc.badge.plus")
                            .foregroundColor(.red)
                    }
                    .help("DEBUG: Seleccionar archivo")
                    
                    Button(action: { viewModel.checkAPIConnectivity() }) {
                        Image(systemName: "wifi")
                            .foregroundColor(.blue)
                    }
                    .help("Verificar conectividad")
                    
                    Button(action: { showSettings = true }) {
                        Image(systemName: "gear")
                            .foregroundColor(.blue)
                    }
                    .help("Configuración")
                }
            }
        }
    }
    
    // MARK: - Sidebar
    private var sidebar: some View {
        List(selection: $selectedTab) {
            Section("Principal") {
                NavigationLink(value: TabItem.conversion) {
                    Label("Conversión", systemImage: "arrow.triangle.2.circlepath")
                }
                
                NavigationLink(value: TabItem.history) {
                    Label("Historial", systemImage: "clock")
                }
                
                NavigationLink(value: TabItem.files) {
                    Label("Archivos", systemImage: "folder")
                }
            }
            
            Section("Configuración") {
                NavigationLink(value: TabItem.settings) {
                    Label("Configuración", systemImage: "gear")
                }
                
                NavigationLink(value: TabItem.help) {
                    Label("Ayuda", systemImage: "questionmark.circle")
                }
                
                NavigationLink(value: TabItem.privacy) {
                    Label("Privacidad", systemImage: "lock.shield")
                }
            }
        }
        .navigationTitle("Winmail2Zip")
        .listStyle(SidebarListStyle())
    }
    
    // MARK: - Content Area
    private var contentArea: some View {
        Group {
            switch selectedTab {
            case .conversion:
                conversionView
            case .history:
                historyView
            case .files:
                filesView
            case .settings:
                SettingsView.navigation()
            case .help:
                HelpView.navigation()
            case .privacy:
                PrivacyView.navigation()
            }
        }
        .navigationTitle(navigationTitle)
    }
    
    // MARK: - Detail Area
    private var detailArea: some View {
        Group {
            if selectedTab == .conversion {
                conversionDetailView
            } else {
                Text("Selecciona un elemento para ver los detalles")
                    .font(.title2)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
        .navigationTitle("Detalles")
    }
    
    // MARK: - Conversion View
    private var conversionView: some View {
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
            .padding(.horizontal, 32)
            .padding(.vertical, 24)
        }
    }
    
    // MARK: - Conversion Detail View
    private var conversionDetailView: some View {
        Group {
            if let file = viewModel.selectedFile {
                fileDetailView(file: file)
            } else if viewModel.currentStatus == .idle {
                FileDropZone.datFileDropZone { url in
                    viewModel.selectFile(url: url)
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding(60)
            } else if viewModel.currentStatus.isProgress {
                progressDetailView
            } else if let result = viewModel.conversionResult {
                resultDetailView(result: result)
            } else {
                Text("Arrastra un archivo .dat aquí o haz clic en 'Seleccionar Archivo'")
                    .font(.title2)
                    .foregroundColor(.secondary)
                    .frame(maxWidth: .infinity, maxHeight: .infinity)
            }
        }
    }
    
    // MARK: - Header Section
    private var headerSection: some View {
        VStack(spacing: 20) {
            Image(systemName: "doc.text.fill")
                .font(.system(size: 72))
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
        VStack(spacing: 20) {
            StatusIndicator(status: viewModel.currentStatus, size: .large)
            
            if viewModel.currentStatus.isProgress {
                ProgressBar(
                    progress: viewModel.progress,
                    style: .default,
                    showPercentage: true
                )
                .frame(height: 24)
                
                Text(viewModel.statusDescription)
                    .font(.title3)
                    .foregroundColor(.secondary)
                    .multilineTextAlignment(.center)
            }
        }
        .padding(24)
        .background(Color(.windowBackgroundColor))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color(.separatorColor), lineWidth: 1)
        )
    }
    
    // MARK: - File Info Card
    private func fileInfoCard(file: FileInfo) -> some View {
        VStack(spacing: 20) {
            HStack {
                Image(systemName: "doc.text")
                    .font(.title)
                    .foregroundColor(.blue)
                
                VStack(alignment: .leading, spacing: 8) {
                    Text(file.name)
                        .font(.title2)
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
                .buttonStyle(PlainButtonStyle())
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
        .padding(24)
        .background(Color(.windowBackgroundColor))
        .cornerRadius(16)
        .overlay(
            RoundedRectangle(cornerRadius: 16)
                .stroke(Color(.separatorColor), lineWidth: 1)
        )
    }
    
    // MARK: - File Detail View
    private func fileDetailView(file: FileInfo) -> some View {
        ScrollView {
            VStack(spacing: 24) {
                // File Icon
                Image(systemName: "doc.text.fill")
                    .font(.system(size: 100))
                    .foregroundColor(.blue)
                
                // File Name
                Text(file.name)
                    .font(.title)
                    .fontWeight(.bold)
                    .multilineTextAlignment(.center)
                
                // File Details
                VStack(spacing: 20) {
                    detailRow(title: "Tamaño", value: file.formattedSize, icon: "externaldrive")
                    detailRow(title: "Extensión", value: file.fileExtension, icon: "doc.text")
                    detailRow(title: "Fecha de creación", value: file.formattedCreationDate, icon: "calendar.badge.plus")
                    detailRow(title: "Última modificación", value: file.formattedModificationDate, icon: "calendar")
                    detailRow(title: "Ruta", value: file.path, icon: "folder")
                }
                .padding(24)
                .background(Color(.windowBackgroundColor))
                .cornerRadius(16)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color(.separatorColor), lineWidth: 1)
                )
                
                // Validation Status
                HStack {
                    Image(systemName: file.isValidForConversion ? "checkmark.circle.fill" : "xmark.circle.fill")
                        .foregroundColor(file.isValidForConversion ? .green : .red)
                    
                    Text(file.isValidForConversion ? "Archivo válido para conversión" : "Archivo no válido")
                        .foregroundColor(file.isValidForConversion ? .green : .red)
                }
                .font(.title3)
                .padding(16)
                .background(Color(.windowBackgroundColor))
                .cornerRadius(12)
                .overlay(
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(Color(.separatorColor), lineWidth: 1)
                )
            }
            .padding(32)
        }
    }
    
    // MARK: - Progress Detail View
    private var progressDetailView: some View {
        VStack(spacing: 32) {
            // Progress Icon
            Image(systemName: "arrow.triangle.2.circlepath")
                .font(.system(size: 100))
                .foregroundColor(.orange)
            
            // Progress Status
            Text("Procesando archivo...")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            // Progress Bar
            ProgressBar(
                progress: viewModel.progress,
                style: .default,
                showPercentage: true
            )
            .frame(height: 28)
            
            // Status Description
            Text(viewModel.statusDescription)
                .font(.title2)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            // Cancel Button
            if viewModel.canCancel {
                CustomButton.danger("Cancelar Conversión", icon: "stop.circle") {
                    viewModel.cancelOperation()
                }
            }
        }
        .padding(60)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - Result Detail View
    private func resultDetailView(result: ConversionResult) -> some View {
        VStack(spacing: 32) {
            // Result Icon
            Image(systemName: result.isSuccessful ? "checkmark.circle.fill" : "xmark.circle.fill")
                .font(.system(size: 100))
                .foregroundColor(result.isSuccessful ? .green : .red)
            
            // Result Title
            Text(result.isSuccessful ? "Conversión Completada" : "Conversión Fallida")
                .font(.largeTitle)
                .fontWeight(.bold)
                .foregroundColor(result.isSuccessful ? .green : .red)
            
            // Result Message
            Text(result.resultMessage)
                .font(.title2)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            // Processing Time
            if let processingTime = result.processingTime {
                VStack(spacing: 12) {
                    Text("Tiempo de procesamiento")
                        .font(.title3)
                        .foregroundColor(.secondary)
                    
                    Text(result.formattedProcessingTime)
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.blue)
                }
                .padding(24)
                .background(Color(.windowBackgroundColor))
                .cornerRadius(16)
                .overlay(
                    RoundedRectangle(cornerRadius: 16)
                        .stroke(Color(.separatorColor), lineWidth: 1)
                )
            }
            
            // Action Buttons
            HStack(spacing: 20) {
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
        .padding(60)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - History View
    private var historyView: some View {
        VStack(spacing: 20) {
            Image(systemName: "clock")
                .font(.system(size: 80))
                .foregroundColor(.blue)
            
            Text("Historial de Conversiones")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Aquí se mostrará el historial de conversiones realizadas")
                .font(.title2)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }
    
    // MARK: - Files View
    private var filesView: some View {
        VStack(spacing: 20) {
            Image(systemName: "folder")
                .font(.system(size: 80))
                .foregroundColor(.blue)
            
            Text("Gestión de Archivos")
                .font(.largeTitle)
                .fontWeight(.bold)
            
            Text("Aquí podrás gestionar tus archivos convertidos y temporales")
                .font(.title2)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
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
        HStack(spacing: 20) {
            Image(systemName: icon)
                .font(.title3)
                .foregroundColor(.blue)
                .frame(width: 24)
            
            VStack(alignment: .leading, spacing: 6) {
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
        switch selectedTab {
        case .conversion:
            return "Conversión"
        case .history:
            return "Historial"
        case .files:
            return "Archivos"
        case .settings:
            return "Configuración"
        case .help:
            return "Ayuda"
        case .privacy:
            return "Privacidad"
        }
    }
}

// MARK: - Tab Items

enum TabItem: Hashable {
    case conversion
    case history
    case files
    case settings
    case help
    case privacy
}

// MARK: - Previews

#Preview("MainView macOS - Light Theme") {
    MainViewmacOS()
        .preferredColorScheme(.light)
}

#Preview("MainView macOS - Dark Theme") {
    MainViewmacOS()
        .preferredColorScheme(.dark)
}

// MARK: - Extensions

extension MainViewmacOS {
    
    /// Vista principal para macOS
    static func main() -> some View {
        MainViewmacOS()
    }
}
#endif
