import SwiftUI

struct SearchView: View {
    @State private var query = ""
    @State private var selectedSections: Set<QuantaSection> = []
    @State private var results: [Article] = []
    @State private var isLoading = false
    @State private var errorMessage: String?
    @State private var searchTask: Task<Void, Never>?

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 0, pinnedViews: [.sectionHeaders]) {
                    FadingQuantaHeader(title: "Search")
                        .padding(.top, QuantaTheme.topHeaderPadding)
                        .padding(.bottom, QuantaTheme.gapAfterHeader)

                    Section {
                        resultsArea
                        resultsArea
                            .padding(.top, QuantaTheme.gapAfterSearchPanel)
                    } header: {
                        stickySearchControls
                    }
                }
            }
            .coordinateSpace(name: "pageScroll")
            .navigationBarHidden(true)
            .onChange(of: query) {
                scheduleSearch()
            }
            .onChange(of: selectedSections) {
                scheduleSearch()
            }
        }
    }

    private var stickySearchControls: some View {
        SearchFilterPanel(
            query: $query,
            selectedSections: $selectedSections,
            prompt: "Search Quanta"
        )
        .background(Color.clear)
    }

    @ViewBuilder
    private var resultsArea: some View {
        if isLoading && results.isEmpty {
            VStack {
                ProgressView("Searching...")
            }
            .frame(maxWidth: .infinity, minHeight: 400)
        } else if let errorMessage {
            ContentUnavailableView(
                "Search failed",
                systemImage: "magnifyingglass",
                description: Text(errorMessage)
            )
            .frame(maxWidth: .infinity, minHeight: 400)
        } else if results.isEmpty {
            ContentUnavailableView(
                query.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty ? "Search Quanta" : "No results",
                systemImage: "magnifyingglass",
                description: Text("Type a topic, article title, author, or keyword.")
            )
            .frame(maxWidth: .infinity, minHeight: 400)
        } else {
            LazyVStack(spacing: 0) {
                ForEach(results) { article in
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

    private func scheduleSearch() {
        searchTask?.cancel()

        let cleanedQuery = query.trimmingCharacters(in: .whitespacesAndNewlines)
        let currentSections = selectedSections

        guard !cleanedQuery.isEmpty else {
            results = []
            errorMessage = nil
            isLoading = false
            return
        }

        searchTask = Task {
            try? await Task.sleep(for: .milliseconds(350))

            guard !Task.isCancelled else {
                return
            }

            await search(query: cleanedQuery, selectedSections: currentSections)
        }
    }

    private func search(query: String, selectedSections: Set<QuantaSection>) async {
        isLoading = true
        defer { isLoading = false }

        do {
            results = try await QuantaAPIService.shared.searchPosts(
                query: query,
                selectedSections: selectedSections
            )
            errorMessage = nil
        } catch {
            if !Task.isCancelled {
                errorMessage = error.localizedDescription
            }
        }
    }
}
