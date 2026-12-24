//
//  LIMINALApp.swift
//  LIMINAL TEAM · v2.0 Pro
//
//  Điểm vào app — mở lên là vào thẳng menu, không có màn nhập khoá.
//

import SwiftUI

@main
struct LIMINALApp: App {

    @StateObject private var app = AppState.shared
    @StateObject private var engine = EngineCore.shared

    var body: some Scene {
        WindowGroup {
            RootView()
                .environmentObject(app)
                .environmentObject(engine)
                .preferredColorScheme(.dark)
        }
    }
}
