//
//  SawahiliApp.swift
//  Sawahili
//
//  Created by Sabir Mondal on 15/01/26.
//

import SwiftUI

@main
struct SawahiliApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .commands {
            CommandGroup(after: .newItem) {

                Button("Open") {
                    NotificationCenter.default.post(name: .openFile, object: nil)
                }
                .keyboardShortcut("o")

                Button("Save") {
                    NotificationCenter.default.post(name: .saveFile, object: nil)
                }
                .keyboardShortcut("s")
            }
        }
    }
}
