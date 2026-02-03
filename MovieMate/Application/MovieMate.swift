//
//  BlossomMovieApp.swift
//  BlossomMovie
//
//  Created by PoojaKamble on 30/1/26.
//

import SwiftUI
import SwiftData

@main
struct MovieMate: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Title.self)
    }
}





