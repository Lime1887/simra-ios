//
//  SimRaApp.swift
//  SimRa
//
//  Created by Emil Pauls on 27.08.26.
//  Copyright © 2026 Mobile Cloud Computing an der Fakultät IV (Elektrotechnik und Informatik) der TU Berlin. All rights reserved.
//


import SwiftUI
import CoreLocation
import CoreMotion

@main
struct SimRaApp: App {
    @UIApplicationDelegateAdaptor(AppDelegate.self) private var appDelegate
    @StateObject private var bluetoothObserver = BluetoothObserver()
    @AppStorage("appAppearance") private var appAppearance: String = "auto"
    @AppStorage("appLanguage") private var appLanguage: String = "auto"
    @Environment(\.scenePhase) private var scenePhase

    init() {
        LanguageLocalization.apply(UserDefaults.standard.string(forKey: "appLanguage") ?? "auto")
    }
    
    var body: some Scene {
        WindowGroup {
            MainView()
                .id(appLanguage)
                .environment(\.locale, Locale(identifier: appLanguage == "auto" ? Locale.current.identifier : appLanguage))
                .preferredColorScheme(colorScheme)
                .alert("SimRa", isPresented: $bluetoothObserver.showDisconnectAlert) {
                    Button("Cancel", role: .cancel) { }
                } message: {
                    Text("Device disconnected")
                }
        }
        .onChange(of: scenePhase) { _, newPhase in
            guard newPhase == .active else { return }
            appDelegate.handleSceneDidBecomeActive()
        }
    }

    // MARK: - Color Scheme

    private var colorScheme: ColorScheme? {
        switch appAppearance {
        case "light":
            return .light
        case "dark":
            return .dark
        case "system", "auto":
            return nil // Follow system

        default:
            return nil
        }
    }

}
