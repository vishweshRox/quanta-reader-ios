import Foundation

enum ArticleMapper {
    static func article(from post: WPPost, fallbackSection: QuantaSection) -> Article? {
        guard let link = URL(string: post.link) else {
            return nil
        }

        let media = post.embedded?.featuredMedia?.first
        let authorName = post.embedded?.author?.first?.name

        let sections = QuantaSection.sections(fromCategoryIDs: post.categories)
        let sectionNames = sections.isEmpty
            ? [fallbackSection.rawValue]
            : sections.map { $0.rawValue }

        return Article(
            id: post.id,
            title: post.title.rendered.strippingHTML.decodingHTMLEntities,
            summary: post.excerpt.rendered.strippingHTML.decodingHTMLEntities,
            link: link,
            date: DateParser.parseQuantaDate(post.date),
            authorName: authorName,
            imageURL: media?.bestCardImageURL,
            imageAltText: media?.altText,
            sectionNames: sectionNames
        )
    }
}
