import SwiftUI

struct SectionsView: View {
    private let sections: [QuantaSection] = [
        .computerScience,
        .mathematics,
        .physics,
        .biology
    ]

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 0) {
                    FadingQuantaHeader(title: "Sections")
                        .padding(.top, QuantaTheme.topHeaderPadding)
                        .padding(.bottom, QuantaTheme.gapAfterHeader)

                    sectionCard
                        .padding(.horizontal)

                    Spacer(minLength: 80)
                }
            }
            .coordinateSpace(name: "pageScroll")
            .navigationBarHidden(true)
        }
    }

    private var sectionCard: some View {
        VStack(spacing: 0) {
            ForEach(sections) { section in
                NavigationLink {
                    ArticleListView(section: section, showBackButton: true)
                } label: {
                    sectionRow(section)
                }
                .buttonStyle(.plain)

                if section != sections.last {
                    Divider()
                        .padding(.leading, 80)
                }
            }
        }
        .background(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .fill(QuantaTheme.orange.opacity(0.08))
        )
        .overlay(
            RoundedRectangle(cornerRadius: 26, style: .continuous)
                .stroke(QuantaTheme.orange.opacity(0.35), lineWidth: 1)
        )
    }

    private func sectionRow(_ section: QuantaSection) -> some View {
        HStack(spacing: 16) {
            Image(systemName: iconName(for: section))
                .font(.title2)
                .foregroundStyle(QuantaTheme.orange)
                .frame(width: 42)

            VStack(alignment: .leading, spacing: 4) {
                Text(section.rawValue)
                    .font(.headline)
                    .foregroundStyle(.primary)

                Text(description(for: section))
                    .font(.subheadline)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.subheadline)
                .foregroundStyle(QuantaTheme.orange.opacity(0.8))
        }
        .padding(.horizontal)
        .padding(.vertical, 18)
    }

    private func iconName(for section: QuantaSection) -> String {
        switch section {
        case .home:
            return "house"
        case .mathematics:
            return "function"
        case .physics:
            return "atom"
        case .biology:
            return "leaf"
        case .computerScience:
            return "desktopcomputer"
        }
    }

    private func description(for section: QuantaSection) -> String {
        switch section {
        case .home:
            return "Latest stories from Quanta."
        case .mathematics:
            return "Mathematics articles and explainers."
        case .physics:
            return "Physics, quantum theory, cosmology, and more."
        case .biology:
            return "Biology, evolution, neuroscience, and life science."
        case .computerScience:
            return "Algorithms, computation, AI, and theory."
        }
    }
}
