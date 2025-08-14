//
//  ContentView.swift
//  Winmail2Zip
//
//  Created by Gustavo Orlando Durán Bustos on 12/08/25.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        #if os(macOS)
        SimpleMainView()
            .frame(minWidth: 400, maxWidth: 450, minHeight: 650, maxHeight: 700)
            .modifier(WindowSizeModifier())
        #else
        SimpleMainViewiOS()
        #endif
    }
}

struct WindowSizeModifier: ViewModifier {
    func body(content: Content) -> some View {
        content
            .onAppear {
                #if os(macOS)
                DispatchQueue.main.async {
                    if let window = NSApplication.shared.windows.first {
                        window.setContentSize(NSSize(width: 420, height: 680))
                        window.center()
                    }
                }
                #endif
            }
    }
}

#Preview {
    ContentView()
        .frame(width: 420, height: 680)
}
