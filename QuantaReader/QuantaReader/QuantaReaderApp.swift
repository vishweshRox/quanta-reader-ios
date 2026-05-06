import SwiftUI

@main
struct QuantaReaderApp: App {
    @StateObject private var bookmarkStore = BookmarkStore()

    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(bookmarkStore)
        }
    }
}
