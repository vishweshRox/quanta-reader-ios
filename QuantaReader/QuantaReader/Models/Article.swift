import Foundation

struct Article: Identifiable, Hashable, Codable {
    let id: Int
    let title: String
    let summary: String
    let link: URL
    let date: Date?
    let authorName: String?
    let imageURL: URL?
    let imageAltText: String?
    let sectionNames: [String]
}
