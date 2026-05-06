import Foundation

final class QuantaAPIService {
    static let shared = QuantaAPIService()

    private init() {}

    func fetchPosts(section: QuantaSection, page: Int = 1, perPage: Int = 20) async throws -> [Article] {
        var components = URLComponents(string: "https://www.quantamagazine.org/wp-json/wp/v2/posts")!

        var queryItems = [
            URLQueryItem(name: "per_page", value: "\(perPage)"),
            URLQueryItem(name: "page", value: "\(page)"),
            URLQueryItem(name: "_embed", value: "true")
        ]

        if let categoryID = section.categoryID {
            queryItems.append(URLQueryItem(name: "categories", value: "\(categoryID)"))
        }

        components.queryItems = queryItems

        guard let url = components.url else {
            throw URLError(.badURL)
        }

        let (data, response) = try await dataWithRetry(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let posts = try JSONDecoder().decode([WPPost].self, from: data)

        return posts.compactMap {
            ArticleMapper.article(from: $0, fallbackSection: section)
        }
    }

    func searchPosts(query: String, selectedSections: Set<QuantaSection>, perPage: Int = 20) async throws -> [Article] {
        var components = URLComponents(string: "https://www.quantamagazine.org/wp-json/wp/v2/posts")!

        var queryItems = [
            URLQueryItem(name: "search", value: query),
            URLQueryItem(name: "per_page", value: "\(perPage)"),
            URLQueryItem(name: "_embed", value: "true")
        ]

        let categoryIDs = selectedSections.compactMap { $0.categoryID }

        if !categoryIDs.isEmpty {
            queryItems.append(
                URLQueryItem(
                    name: "categories",
                    value: categoryIDs.map(String.init).joined(separator: ",")
                )
            )
        }

        components.queryItems = queryItems

        guard let url = components.url else {
            throw URLError(.badURL)
        }

        let (data, response) = try await dataWithRetry(from: url)

        guard let httpResponse = response as? HTTPURLResponse,
              (200..<300).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let posts = try JSONDecoder().decode([WPPost].self, from: data)

        return posts.compactMap {
            ArticleMapper.article(from: $0, fallbackSection: .home)
        }
    }
    
    private func dataWithRetry(from url: URL, retries: Int = 1) async throws -> (Data, URLResponse) {
        do {
            return try await URLSession.shared.data(from: url)
        } catch {
            if retries > 0,
               let urlError = error as? URLError,
               urlError.code == .networkConnectionLost || urlError.code == .timedOut {
                try? await Task.sleep(for: .milliseconds(400))
                return try await dataWithRetry(from: url, retries: retries - 1)
            }

            throw error
        }
    }
}
