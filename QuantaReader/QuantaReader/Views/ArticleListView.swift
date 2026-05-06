import SwiftUI

struct ArticleListView: View {
    let section: QuantaSection
    var showBackButton: Bool = false

    @Environment(\.dismiss) private var dismiss
    @StateObject private var viewModel = ArticleListViewModel()

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 0) {
                    FadingQuantaHeader(
                        title: section.rawValue,
                        showBackButton: showBackButton,
                        onBack: {
                            dismiss()
                        }
                    )
                    .padding(.top, QuantaTheme.topHeaderPadding)
                    .padding(.bottom, QuantaTheme.gapAfterHeader)

                    content
                }
            }
            .coordinateSpace(name: "pageScroll")
            .refreshable {
                await viewModel.load(section: section)
            }
            .task {
                if viewModel.articles.isEmpty {
                    await viewModel.load(section: section)
                }
            }
            .navigationBarHidden(true)
        }
    }

    @ViewBuilder
    private var content: some View {
        if viewModel.isLoading && viewModel.articles.isEmpty {
            ProgressView("Loading articles...")
                .frame(maxWidth: .infinity, minHeight: 400)
        } else if let errorMessage = viewModel.errorMessage {
            ContentUnavailableView(
                "Could not load articles",
                systemImage: "wifi.exclamationmark",
                description: Text(errorMessage)
            )
            .frame(maxWidth: .infinity, minHeight: 400)
        } else {
            LazyVStack(spacing: 0) {
                ForEach(viewModel.articles) { article in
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
