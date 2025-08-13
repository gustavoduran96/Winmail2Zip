//
//  MainView.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

#if os(macOS)
import SwiftUI

struct MainView: View {
    
    // MARK: - Properties
    @Environment(\.horizontalSizeClass) private var horizontalSizeClass
    @Environment(\.verticalSizeClass) private var verticalSizeClass
    
    // MARK: - Body
    var body: some View {
        Group {
            #if os(iOS)
            if UIDevice.current.userInterfaceIdiom == .pad {
                // iPadOS - NavigationSplitView
                MainViewiPadOS()
            } else {
                // iOS - NavigationView
                MainViewiOS()
            }
            #elseif os(macOS)
            // macOS - NavigationSplitView con características nativas
            MainViewmacOS()
            #else
            // Fallback para otras plataformas
            MainViewiOS()
            #endif
        }
    }
}

// MARK: - Platform Detection

extension MainView {
    
    /// Detecta si estamos en iOS
    private var isIOS: Bool {
        #if os(iOS)
        return true
        #else
        return false
        #endif
    }
    
    /// Detecta si estamos en iPadOS
    private var isIPadOS: Bool {
        #if os(iOS)
        return UIDevice.current.userInterfaceIdiom == .pad
        #else
        return false
        #endif
    }
    
    /// Detecta si estamos en macOS
    private var isMacOS: Bool {
        #if os(macOS)
        return true
        #else
        return false
        #endif
    }
    
    /// Obtiene la vista apropiada para la plataforma actual
    private var platformSpecificView: some View {
        Group {
            if isIPadOS {
                MainViewiPadOS()
            } else if isIOS {
                MainViewiOS()
            } else if isMacOS {
                MainViewmacOS()
            } else {
                MainViewiOS() // Fallback
            }
        }
    }
}

// MARK: - Previews

#Preview("MainView - iOS") {
    MainView()
        .previewDevice(PreviewDevice(rawValue: "iPhone 15"))
}

#Preview("MainView - iPadOS") {
    MainView()
        .previewDevice(PreviewDevice(rawValue: "iPad Pro (12.9-inch) (6th generation)"))
}

#Preview("MainView - macOS") {
    MainView()
        .previewDevice(PreviewDevice(rawValue: "Mac"))
}

// MARK: - Extensions

extension MainView {
    
    /// Vista principal unificada
    static func main() -> some View {
        MainView()
    }
    
    /// Vista principal para iOS
    static func iOS() -> some View {
        MainViewiOS()
    }
    
    /// Vista principal para iPadOS
    static func iPadOS() -> some View {
        MainViewiPadOS()
    }
    
    /// Vista principal para macOS
    static func macOS() -> some View {
        MainViewmacOS()
    }
}

#endif
