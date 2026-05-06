import Foundation
import Combine

@MainActor
final class ArticleListViewModel: ObservableObject {
    @Published var articles: [Article] = []
    @Published var errorMessage: String?
    @Published var isLoading = false

    func load(section: QuantaSection) async {
        if isLoading {
            return
        }

        isLoading = true
        defer { isLoading = false }

        do {
            let freshArticles = try await QuantaAPIService.shared.fetchPosts(section: section)
            articles = freshArticles
            errorMessage = nil
        } catch {
            // If we already have articles, do not replace the feed with an error screen.
            // This prevents manual refresh from making the page look broken.
            if articles.isEmpty {
                errorMessage = userFriendlyMessage(for: error)
            } else {
                errorMessage = nil
                print("Refresh failed but existing articles were kept: \(error.localizedDescription)")
            }
        }
    }

    private func userFriendlyMessage(for error: Error) -> String {
        if let urlError = error as? URLError {
            switch urlError.code {
            case .networkConnectionLost:
                return "The connection was interrupted. Pull to refresh again."
            case .notConnectedToInternet:
                return "You appear to be offline."
            case .timedOut:
                return "The request timed out. Try again."
            default:
                return urlError.localizedDescription
            }
        }

        return error.localizedDescription
    }
}
