//
//  MathAppApp.swift
//  MathApp
//
//  Created by David Gibbon on 3/9/2025.
//

import SwiftUI
import SwiftData

@main
struct MathQuestApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [Item.self])
    }
}
