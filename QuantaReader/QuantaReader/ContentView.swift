import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            ArticleListView(section: .home)
                .tabItem {
                    Label("Home", systemImage: "house")
                }

            SectionsView()
                .tabItem {
                    Label("Sections", systemImage: "square.grid.2x2")
                }

            SearchView()
                .tabItem {
                    Label("Search", systemImage: "magnifyingglass")
                }

            BookmarksView()
                .tabItem {
                    Label("Saved", systemImage: "bookmark")
                }
        }
        .tint(QuantaTheme.orange)
    }
}

#Preview {
    ContentView()
        .environmentObject(BookmarkStore())
}
