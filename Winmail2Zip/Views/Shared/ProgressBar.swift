//
//  ProgressBar.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import SwiftUI

struct ProgressBar: View {
    
    // MARK: - Properties
    let progress: Double
    let style: ProgressStyle
    let showPercentage: Bool
    let animated: Bool
    
    // MARK: - Initialization
    init(
        progress: Double,
        style: ProgressStyle = .default,
        showPercentage: Bool = true,
        animated: Bool = true
    ) {
        self.progress = max(0, min(1, progress)) // Clamp between 0 and 1
        self.style = style
        self.showPercentage = showPercentage
        self.animated = animated
    }
    
    // MARK: - Body
    var body: some View {
        VStack(spacing: 8) {
            // Barra de progreso
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    // Fondo de la barra
                    RoundedRectangle(cornerRadius: style.cornerRadius)
                        .fill(style.backgroundColor)
                        .frame(height: style.height)
                    
                    // Barra de progreso
                    RoundedRectangle(cornerRadius: style.cornerRadius)
                        .fill(progressGradient)
                        .frame(width: geometry.size.width * progress, height: style.height)
                        .animation(animated ? .easeInOut(duration: 0.3) : nil, value: progress)
                }
            }
            .frame(height: style.height)
            
            // Porcentaje (opcional)
            if showPercentage {
                HStack {
                    Text("\(Int(progress * 100))%")
                        .font(.system(size: 14, weight: .medium))
                        .foregroundColor(style.textColor)
                    
                    Spacer()
                    
                    if style.showProgressText {
                        Text(progressText)
                            .font(.system(size: 12, weight: .regular))
                            .foregroundColor(style.textColor.opacity(0.7))
                    }
                }
            }
        }
    }
    
    // MARK: - Computed Properties
    
    private var progressGradient: LinearGradient {
        switch style {
        case .default:
            return LinearGradient(
                colors: [.blue, .blue.opacity(0.8)],
                startPoint: .leading,
                endPoint: .trailing
            )
        case .success:
            return LinearGradient(
                colors: [.green, .green.opacity(0.8)],
                startPoint: .leading,
                endPoint: .trailing
            )
        case .warning:
            return LinearGradient(
                colors: [.orange, .orange.opacity(0.8)],
                startPoint: .leading,
                endPoint: .trailing
            )
        case .danger:
            return LinearGradient(
                colors: [.red, .red.opacity(0.8)],
                startPoint: .leading,
                endPoint: .trailing
            )
        case .custom(let colors):
            return LinearGradient(
                colors: colors,
                startPoint: .leading,
                endPoint: .trailing
            )
        }
    }
    
    private var progressText: String {
        if progress == 0 {
            return "Iniciando..."
        } else if progress < 0.25 {
            return "Preparando..."
        } else if progress < 0.5 {
            return "Procesando..."
        } else if progress < 0.75 {
            return "Finalizando..."
        } else if progress < 1.0 {
            return "Completando..."
        } else {
            return "Completado"
        }
    }
}

// MARK: - Progress Styles

enum ProgressStyle {
    case `default`
    case success
    case warning
    case danger
    case custom(colors: [Color])
    
    var backgroundColor: Color {
        switch self {
        case .default, .success, .warning, .danger:
            return .gray.opacity(0.2)
        case .custom:
            return .gray.opacity(0.2)
        }
    }
    
    var textColor: Color {
        switch self {
        case .default, .success, .warning, .danger:
            return .primary
        case .custom:
            return .primary
        }
    }
    
    var height: CGFloat {
        switch self {
        case .default, .success, .warning, .danger:
            return 8
        case .custom:
            return 8
        }
    }
    
    var cornerRadius: CGFloat {
        switch self {
        case .default, .success, .warning, .danger:
            return 4
        case .custom:
            return 4
        }
    }
    
    var showProgressText: Bool {
        switch self {
        case .default, .success, .warning, .danger:
            return true
        case .custom:
            return true
        }
    }
}

// MARK: - Previews

#Preview("Progress Bar Styles") {
    VStack(spacing: 20) {
        ProgressBar(progress: 0.3, style: .default)
        ProgressBar(progress: 0.6, style: .success)
        ProgressBar(progress: 0.8, style: .warning)
        ProgressBar(progress: 0.45, style: .danger)
        
        ProgressBar(
            progress: 0.75,
            style: .custom(colors: [.purple, .pink]),
            showPercentage: false
        )
        
        ProgressBar(progress: 1.0, style: .success)
    }
    .padding()
}

#Preview("Progress Bar States") {
    VStack(spacing: 20) {
        ProgressBar(progress: 0.0)
        ProgressBar(progress: 0.25)
        ProgressBar(progress: 0.5)
        ProgressBar(progress: 0.75)
        ProgressBar(progress: 1.0)
    }
    .padding()
}

// MARK: - Convenience Initializers

extension ProgressBar {
    
    /// Barra de progreso por defecto
    static func `default`(_ progress: Double, showPercentage: Bool = true) -> ProgressBar {
        return ProgressBar(progress: progress, style: .default, showPercentage: showPercentage)
    }
    
    /// Barra de progreso de éxito
    static func success(_ progress: Double, showPercentage: Bool = true) -> ProgressBar {
        return ProgressBar(progress: progress, style: .success, showPercentage: showPercentage)
    }
    
    /// Barra de progreso de advertencia
    static func warning(_ progress: Double, showPercentage: Bool = true) -> ProgressBar {
        return ProgressBar(progress: progress, style: .warning, showPercentage: showPercentage)
    }
    
    /// Barra de progreso de peligro
    static func danger(_ progress: Double, showPercentage: Bool = true) -> ProgressBar {
        return ProgressBar(progress: progress, style: .danger, showPercentage: showPercentage)
    }
    
    /// Barra de progreso personalizada
    static func custom(_ progress: Double, colors: [Color], showPercentage: Bool = true) -> ProgressBar {
        return ProgressBar(progress: progress, style: .custom(colors: colors), showPercentage: showPercentage)
    }
}
