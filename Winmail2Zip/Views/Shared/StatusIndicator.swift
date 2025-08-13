//
//  StatusIndicator.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import SwiftUI

struct StatusIndicator: View {
    
    // MARK: - Properties
    let status: ConversionStatus
    let showIcon: Bool
    let showText: Bool
    let size: StatusSize
    
    // MARK: - Initialization
    init(
        status: ConversionStatus,
        showIcon: Bool = true,
        showText: Bool = true,
        size: StatusSize = .medium
    ) {
        self.status = status
        self.showIcon = showIcon
        self.showText = showText
        self.size = size
    }
    
    // MARK: - Body
    var body: some View {
        HStack(spacing: size.spacing) {
            if showIcon {
                statusIcon
            }
            
            if showText {
                statusText
            }
        }
        .padding(.horizontal, size.horizontalPadding)
        .padding(.vertical, size.verticalPadding)
        .background(statusBackground)
        .foregroundColor(statusForeground)
        .cornerRadius(size.cornerRadius)
        .overlay(
            RoundedRectangle(cornerRadius: size.cornerRadius)
                .stroke(statusBorderColor, lineWidth: statusBorderWidth)
        )
        .animation(.easeInOut(duration: 0.3), value: status)
    }
    
    // MARK: - Computed Properties
    
    private var statusIcon: some View {
        Image(systemName: status.icon)
            .font(.system(size: size.iconSize, weight: .medium))
            .foregroundColor(statusForeground)
    }
    
    private var statusText: some View {
        Text(status.shortDescription)
            .font(.system(size: size.textSize, weight: .medium))
            .foregroundColor(statusForeground)
    }
    
    private var statusBackground: Color {
        switch status {
        case .idle:
            return .gray.opacity(0.1)
        case .fileSelected:
            return .blue.opacity(0.1)
        case .validating, .uploading, .converting, .downloading:
            return .orange.opacity(0.1)
        case .completed:
            return .green.opacity(0.1)
        case .failed:
            return .red.opacity(0.1)
        case .cancelled:
            return .gray.opacity(0.1)
        }
    }
    
    private var statusForeground: Color {
        switch status {
        case .idle:
            return .gray
        case .fileSelected:
            return .blue
        case .validating, .uploading, .converting, .downloading:
            return .orange
        case .completed:
            return .green
        case .failed:
            return .red
        case .cancelled:
            return .gray
        }
    }
    
    private var statusBorderColor: Color {
        switch status {
        case .idle:
            return .gray.opacity(0.3)
        case .fileSelected:
            return .blue.opacity(0.3)
        case .validating, .uploading, .converting, .downloading:
            return .orange.opacity(0.3)
        case .completed:
            return .green.opacity(0.3)
        case .failed:
            return .red.opacity(0.3)
        case .cancelled:
            return .gray.opacity(0.3)
        }
    }
    
    private var statusBorderWidth: CGFloat {
        switch status {
        case .idle, .cancelled:
            return 0
        default:
            return 1
        }
    }
}

// MARK: - Status Sizes

enum StatusSize {
    case small
    case medium
    case large
    
    var spacing: CGFloat {
        switch self {
        case .small:
            return 4
        case .medium:
            return 6
        case .large:
            return 8
        }
    }
    
    var horizontalPadding: CGFloat {
        switch self {
        case .small:
            return 8
        case .medium:
            return 12
        case .large:
            return 16
        }
    }
    
    var verticalPadding: CGFloat {
        switch self {
        case .small:
            return 4
        case .medium:
            return 6
        case .large:
            return 8
        }
    }
    
    var cornerRadius: CGFloat {
        switch self {
        case .small:
            return 6
        case .medium:
            return 8
        case .large:
            return 12
        }
    }
    
    var iconSize: CGFloat {
        switch self {
        case .small:
            return 12
        case .medium:
            return 16
        case .large:
            return 20
        }
    }
    
    var textSize: CGFloat {
        switch self {
        case .small:
            return 10
        case .medium:
            return 12
        case .large:
            return 14
        }
    }
}

// MARK: - Previews

#Preview("Status Indicators - All States") {
    VStack(spacing: 16) {
        StatusIndicator(status: .idle)
        StatusIndicator(status: .fileSelected)
        StatusIndicator(status: .validating)
        StatusIndicator(status: .uploading)
        StatusIndicator(status: .converting)
        StatusIndicator(status: .downloading)
        StatusIndicator(status: .completed)
        StatusIndicator(status: .failed)
        StatusIndicator(status: .cancelled)
    }
    .padding()
}

#Preview("Status Indicators - Different Sizes") {
    VStack(spacing: 16) {
        StatusIndicator(status: .completed, size: .small)
        StatusIndicator(status: .completed, size: .medium)
        StatusIndicator(status: .completed, size: .large)
    }
    .padding()
}

#Preview("Status Indicators - Icon Only") {
    HStack(spacing: 16) {
        StatusIndicator(status: .completed, showIcon: true, showText: false)
        StatusIndicator(status: .failed, showIcon: true, showText: false)
        StatusIndicator(status: .converting, showIcon: true, showText: false)
    }
    .padding()
}

#Preview("Status Indicators - Text Only") {
    HStack(spacing: 16) {
        StatusIndicator(status: .completed, showIcon: false, showText: true)
        StatusIndicator(status: .failed, showIcon: false, showText: true)
        StatusIndicator(status: .converting, showIcon: false, showText: true)
    }
    .padding()
}

// MARK: - Convenience Initializers

extension StatusIndicator {
    
    /// Indicador de estado pequeño
    static func small(_ status: ConversionStatus, showIcon: Bool = true, showText: Bool = true) -> StatusIndicator {
        return StatusIndicator(status: status, showIcon: showIcon, showText: showText, size: .small)
    }
    
    /// Indicador de estado mediano
    static func medium(_ status: ConversionStatus, showIcon: Bool = true, showText: Bool = true) -> StatusIndicator {
        return StatusIndicator(status: status, showIcon: showIcon, showText: showText, size: .medium)
    }
    
    /// Indicador de estado grande
    static func large(_ status: ConversionStatus, showIcon: Bool = true, showText: Bool = true) -> StatusIndicator {
        return StatusIndicator(status: status, showIcon: showIcon, showText: showText, size: .large)
    }
    
    /// Indicador de estado solo con icono
    static func iconOnly(_ status: ConversionStatus, size: StatusSize = .medium) -> StatusIndicator {
        return StatusIndicator(status: status, showIcon: true, showText: false, size: size)
    }
    
    /// Indicador de estado solo con texto
    static func textOnly(_ status: ConversionStatus, size: StatusSize = .medium) -> StatusIndicator {
        return StatusIndicator(status: status, showIcon: false, showText: true, size: size)
    }
}
