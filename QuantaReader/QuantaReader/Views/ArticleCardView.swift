import SwiftUI

struct ArticleCardView: View {
    let article: Article

    @EnvironmentObject private var bookmarkStore: BookmarkStore

    var body: some View {
        VStack(alignment: .leading, spacing: 10) {
            imageView

            HStack(alignment: .top, spacing: 10) {
                VStack(alignment: .leading, spacing: 10) {
                    Text(article.sectionNames.map { $0.uppercased() }.joined(separator: " • "))
                        .font(.caption)
                        .fontWeight(.bold)
                        .foregroundStyle(QuantaTheme.orange)

                    Text(article.title)
                        .font(.system(.title3, design: .serif))
                        .fontWeight(.semibold)
                        .foregroundStyle(.primary)

                    Text(article.summary)
                        .font(.subheadline)
                        .foregroundStyle(.secondary)
                        .lineLimit(3)

                    if let authorName = article.authorName {
                        Text(authorName)
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }

                    if let date = article.date {
                        Text(date.formatted(date: .abbreviated, time: .omitted))
                            .font(.caption)
                            .foregroundStyle(.secondary)
                    }
                }

                Spacer(minLength: 8)

                Button {
                    bookmarkStore.toggle(article)
                } label: {
                    Image(systemName: bookmarkStore.isSaved(article) ? "bookmark.fill" : "bookmark")
                        .font(.title3)
                        .foregroundStyle(bookmarkStore.isSaved(article) ? QuantaTheme.orange : .secondary)
                        .frame(width: 34, height: 34)
                        .background(QuantaTheme.orange.opacity(bookmarkStore.isSaved(article) ? 0.14 : 0.06))
                        .clipShape(Circle())
                }
                .buttonStyle(.borderless)
                .accessibilityLabel(bookmarkStore.isSaved(article) ? "Unsave article" : "Save article")
            }
        }
        .padding(.vertical, 10)
    }

    @ViewBuilder
    private var imageView: some View {
        if let imageURL = article.imageURL {
            AsyncImage(url: imageURL) { phase in
                switch phase {
                case .empty:
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.gray.opacity(0.15))
                        .frame(height: 190)

                case .success(let image):
                    image
                        .resizable()
                        .scaledToFill()
                        .frame(height: 190)
                        .clipShape(RoundedRectangle(cornerRadius: 10))

                case .failure:
                    RoundedRectangle(cornerRadius: 10)
                        .fill(.gray.opacity(0.15))
                        .frame(height: 190)

                @unknown default:
                    EmptyView()
                }
            }
        }
    }
}
