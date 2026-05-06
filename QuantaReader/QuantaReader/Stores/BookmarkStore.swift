import Foundation
import Combine

@MainActor
final class BookmarkStore: ObservableObject {
    @Published private(set) var savedArticles: [Article] = []

    private let key = "savedArticles"

    init() {
        load()
    }

    func isSaved(_ article: Article) -> Bool {
        savedArticles.contains { $0.id == article.id }
    }

    func toggle(_ article: Article) {
        if isSaved(article) {
            savedArticles.removeAll { $0.id == article.id }
        } else {
            savedArticles.insert(article, at: 0)
        }

        save()
    }

    private func load() {
        guard let data = UserDefaults.standard.data(forKey: key) else {
            savedArticles = []
            return
        }

        savedArticles = (try? JSONDecoder().decode([Article].self, from: data)) ?? []
    }

    private func save() {
        guard let data = try? JSONEncoder().encode(savedArticles) else {
            return
        }

        UserDefaults.standard.set(data, forKey: key)
    }
}
