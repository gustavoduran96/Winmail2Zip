//
//  CustomButton.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import SwiftUI

struct CustomButton: View {
    
    // MARK: - Properties
    let title: String
    let icon: String?
    let style: ButtonStyle
    let isEnabled: Bool
    let action: () -> Void
    
    // MARK: - Initialization
    init(
        _ title: String,
        icon: String? = nil,
        style: ButtonStyle = .primary,
        isEnabled: Bool = true,
        action: @escaping () -> Void
    ) {
        self.title = title
        self.icon = icon
        self.style = style
        self.isEnabled = isEnabled
        self.action = action
    }
    
    // MARK: - Body
    var body: some View {
        Button(action: action) {
            HStack(spacing: 8) {
                if let icon = icon {
                    Image(systemName: icon)
                        .font(.system(size: 16, weight: .medium))
                }
                
                Text(title)
                    .font(.system(size: 16, weight: .medium))
            }
            .padding(.horizontal, 20)
            .padding(.vertical, 12)
            .frame(minHeight: 44)
            .background(backgroundColor)
            .foregroundColor(foregroundColor)
            .cornerRadius(12)
            .overlay(
                RoundedRectangle(cornerRadius: 12)
                    .stroke(borderColor, lineWidth: borderWidth)
            )
        }
        .disabled(!isEnabled)
        .scaleEffect(isEnabled ? 1.0 : 0.95)
        .opacity(isEnabled ? 1.0 : 0.6)
        .animation(.easeInOut(duration: 0.2), value: isEnabled)
    }
    
    // MARK: - Computed Properties
    
    private var backgroundColor: Color {
        if !isEnabled {
            return .gray.opacity(0.3)
        }
        
        switch style {
        case .primary:
            return .blue
        case .secondary:
            return .clear
        case .success:
            return .green
        case .danger:
            return .red
        case .warning:
            return .orange
        }
    }
    
    private var foregroundColor: Color {
        if !isEnabled {
            return .gray
        }
        
        switch style {
        case .primary, .success, .danger, .warning:
            return .white
        case .secondary:
            return .blue
        }
    }
    
    private var borderColor: Color {
        if !isEnabled {
            return .gray.opacity(0.3)
        }
        
        switch style {
        case .primary, .success, .danger, .warning:
            return .clear
        case .secondary:
            return .blue
        }
    }
    
    private var borderWidth: CGFloat {
        switch style {
        case .secondary:
            return 1.5
        default:
            return 0
        }
    }
}

// MARK: - Button Styles

enum ButtonStyle {
    case primary
    case secondary
    case success
    case danger
    case warning
}

// MARK: - Previews

#Preview("Primary Button") {
    VStack(spacing: 20) {
        CustomButton("Primary Button", icon: "star.fill") {
            print("Primary tapped")
        }
        
        CustomButton("Secondary Button", icon: "heart", style: .secondary) {
            print("Secondary tapped")
        }
        
        CustomButton("Success Button", icon: "checkmark", style: .success) {
            print("Success tapped")
        }
        
        CustomButton("Danger Button", icon: "trash", style: .danger) {
            print("Danger tapped")
        }
        
        CustomButton("Warning Button", icon: "exclamationmark.triangle", style: .warning) {
            print("Warning tapped")
        }
        
        CustomButton("Disabled Button", icon: "lock", isEnabled: false) {
            print("Disabled tapped")
        }
    }
    .padding()
}

// MARK: - Convenience Initializers

extension CustomButton {
    
    /// Botón primario con icono
    static func primary(_ title: String, icon: String? = nil, action: @escaping () -> Void) -> CustomButton {
        return CustomButton(title, icon: icon, style: .primary, action: action)
    }
    
    /// Botón secundario con icono
    static func secondary(_ title: String, icon: String? = nil, action: @escaping () -> Void) -> CustomButton {
        return CustomButton(title, icon: icon, style: .secondary, action: action)
    }
    
    /// Botón de éxito con icono
    static func success(_ title: String, icon: String? = nil, action: @escaping () -> Void) -> CustomButton {
        return CustomButton(title, icon: icon, style: .success, action: action)
    }
    
    /// Botón de peligro con icono
    static func danger(_ title: String, icon: String? = nil, action: @escaping () -> Void) -> CustomButton {
        return CustomButton(title, icon: icon, style: .danger, action: action)
    }
    
    /// Botón de advertencia con icono
    static func warning(_ title: String, icon: String? = nil, action: @escaping () -> Void) -> CustomButton {
        return CustomButton(title, icon: icon, style: .warning, action: action)
    }
}
