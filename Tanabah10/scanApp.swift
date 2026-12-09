//
//  scanApp.swift
//  Tanabah10
//
//

import SwiftUI

@main
struct scanApp: App {
    @StateObject private var appState = AppState()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(appState)
        }
    }
}
