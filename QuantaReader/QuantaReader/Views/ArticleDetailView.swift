import SwiftUI

struct ArticleDetailView: View {
    let article: Article

    @EnvironmentObject private var bookmarkStore: BookmarkStore

    var body: some View {
        ArticleWebView(url: article.link)
            .ignoresSafeArea(edges: .bottom)
            .navigationTitle("")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .topBarTrailing) {
                    Button {
                        bookmarkStore.toggle(article)
                    } label: {
                        Image(systemName: bookmarkStore.isSaved(article) ? "bookmark.fill" : "bookmark")
                    }
                }
            }
    }
}
