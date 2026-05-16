//
//  MoviesAppApp.swift
//  MoviesApp
//
//  Created by Youssef Mostafa on 09/05/2026.
//

import SwiftUI
import SwiftData

@main
struct MoviesAppApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Title.self)
    }
}
