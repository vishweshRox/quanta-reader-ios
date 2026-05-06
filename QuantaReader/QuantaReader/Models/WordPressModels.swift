import Foundation

struct WPPost: Decodable {
    let id: Int
    let date: String
    let modified: String
    let slug: String
    let link: String
    let title: WPRendered
    let excerpt: WPRendered
    let author: Int
    let featuredMedia: Int
    let categories: [Int]
    let embedded: WPEmbedded?

    enum CodingKeys: String, CodingKey {
        case id
        case date
        case modified
        case slug
        case link
        case title
        case excerpt
        case author
        case categories
        case featuredMedia = "featured_media"
        case embedded = "_embedded"
    }
}

struct WPRendered: Decodable {
    let rendered: String
}

struct WPEmbedded: Decodable {
    let author: [WPAuthor]?
    let featuredMedia: [WPMedia]?

    enum CodingKeys: String, CodingKey {
        case author
        case featuredMedia = "wp:featuredmedia"
    }
}

struct WPAuthor: Decodable {
    let id: Int
    let name: String
    let link: String?
    let description: String?
}

struct WPMedia: Decodable {
    let id: Int
    let sourceURL: String?
    let altText: String?
    let mediaDetails: WPMediaDetails?

    enum CodingKeys: String, CodingKey {
        case id
        case sourceURL = "source_url"
        case altText = "alt_text"
        case mediaDetails = "media_details"
    }
}

struct WPMediaDetails: Decodable {
    let sizes: [String: WPMediaSize]?
}

struct WPMediaSize: Decodable {
    let sourceURL: String?
    let width: Int?
    let height: Int?

    enum CodingKeys: String, CodingKey {
        case sourceURL = "source_url"
        case width
        case height
    }
}

extension WPMedia {
    var bestCardImageURL: URL? {
        if let full = mediaDetails?.sizes?["full"]?.sourceURL,
           let url = URL(string: full) {
            return url
        }

        if let sourceURL,
           let url = URL(string: sourceURL) {
            return url
        }

        return nil
    }
}
