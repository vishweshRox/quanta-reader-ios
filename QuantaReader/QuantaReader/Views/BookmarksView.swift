import SwiftUI

struct BookmarksView: View {
    @EnvironmentObject private var bookmarkStore: BookmarkStore

    @State private var query = ""
    @State private var selectedSections: Set<QuantaSection> = []

    private var filteredArticles: [Article] {
        let cleanedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)

        return bookmarkStore.savedArticles.filter { article in
            let matchesQuery =
                cleanedQuery.isEmpty ||
                article.title.localizedCaseInsensitiveContains(cleanedQuery) ||
                article.summary.localizedCaseInsensitiveContains(cleanedQuery) ||
                article.sectionNames.joined(separator: " ").localizedCaseInsensitiveContains(cleanedQuery) ||
                (article.authorName?.localizedCaseInsensitiveContains(cleanedQuery) ?? false)

            let matchesSections =
                selectedSections.isEmpty ||
                selectedSections.contains { section in
                    article.sectionNames.contains(section.rawValue)
                }

            return matchesQuery && matchesSections
        }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 0, pinnedViews: [.sectionHeaders]) {
                    FadingQuantaHeader(title: "Saved")
                        .padding(.top, QuantaTheme.topHeaderPadding)
                        .padding(.bottom, QuantaTheme.gapAfterHeader)

                    Section {
                        savedArea
                            .padding(.top, QuantaTheme.gapAfterSearchPanel)
                    } header: {
                        stickySearchControls
                    }
                }
            }
            .coordinateSpace(name: "pageScroll")
            .navigationBarHidden(true)
        }
    }

    private var stickySearchControls: some View {
        SearchFilterPanel(
            query: $query,
            selectedSections: $selectedSections,
            prompt: "Search saved articles"
        )
        .background(Color.clear)
    }

    @ViewBuilder
    private var savedArea: some View {
        if bookmarkStore.savedArticles.isEmpty {
            ContentUnavailableView(
                "No saved articles",
                systemImage: "bookmark",
                description: Text("Saved Quanta articles will appear here.")
            )
            .frame(maxWidth: .infinity, minHeight: 400)
        } else if filteredArticles.isEmpty {
            ContentUnavailableView(
                "No matching saved articles",
                systemImage: "magnifyingglass",
                description: Text("Try a different search or category filter.")
            )
            .frame(maxWidth: .infinity, minHeight: 400)
        } else {
            LazyVStack(spacing: 0) {
                ForEach(filteredArticles) { article in
                    NavigationLink {
                        ArticleDetailView(article: article)
                    } label: {
                        ArticleCardView(article: article)
                            .padding(.horizontal)
                    }
                    .buttonStyle(.plain)

                    Divider()
                        .padding(.horizontal)
                }
            }
        }
    }
}
