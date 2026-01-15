//
//  ContentView.swift
//  Sawahili
//
//  Created by Sabir Mondal on 15/01/26.
//

import SwiftUI
import AppKit

struct ContentView: View {


    @State private var text: String = ""

    // Choose your editor color here
    private let editorBackground = Color(nsColor: .textBackgroundColor)

    var body: some View {
        ZStack {
            // One unified background
            editorBackground
                .ignoresSafeArea()

            TextEditor(text: $text)
                .font(.system(size: 14))
                .scrollContentBackground(.hidden) // IMPORTANT
                .padding(8)
        }
        .onReceive(NotificationCenter.default.publisher(for: .openFile)) { _ in
            openFile()
        }
        .onReceive(NotificationCenter.default.publisher(for: .saveFile)) { _ in
            saveFile()
        }
    }

    // MARK: - File Operations

    private func openFile() {
        let panel = NSOpenPanel()
        panel.allowedContentTypes = [.plainText]
        panel.allowsMultipleSelection = false

        if panel.runModal() == .OK, let url = panel.url {
            text = (try? String(contentsOf: url, encoding: .utf8)) ?? ""
        }
    }

    private func saveFile() {
        let panel = NSSavePanel()
        panel.allowedContentTypes = [.plainText]

        if panel.runModal() == .OK, let url = panel.url {
            try? text.write(to: url, atomically: true, encoding: .utf8)
        }
    }
}

extension Notification.Name {
    static let openFile = Notification.Name("openFile")
    static let saveFile = Notification.Name("saveFile")
}
