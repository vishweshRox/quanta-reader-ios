import SwiftUI

struct CategoryFilterView: View {
    @Binding var selectedSections: Set<QuantaSection>

    private let quantaOrange = Color(red: 1.0, green: 0.525, blue: 0.0)

    var body: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                Button {
                    selectedSections.removeAll()
                } label: {
                    Text("All")
                        .font(.caption)
                        .fontWeight(.semibold)
                        .padding(.horizontal, 12)
                        .padding(.vertical, 7)
                        .background(selectedSections.isEmpty ? quantaOrange.opacity(0.18) : Color.gray.opacity(0.12))
                        .foregroundStyle(selectedSections.isEmpty ? quantaOrange : .primary)
                        .clipShape(Capsule())
                }

                ForEach(QuantaSection.searchableSections) { section in
                    Button {
                        toggle(section)
                    } label: {
                        Text(section.shortTitle)
                            .font(.caption)
                            .fontWeight(.semibold)
                            .padding(.horizontal, 12)
                            .padding(.vertical, 7)
                            .background(selectedSections.contains(section) ? quantaOrange.opacity(0.18) : Color.gray.opacity(0.12))
                            .foregroundStyle(selectedSections.contains(section) ? quantaOrange : .primary)
                            .clipShape(Capsule())
                    }
                }
            }
            .padding(.horizontal)
            .padding(.vertical, 6)
        }
    }

    private func toggle(_ section: QuantaSection) {
        if selectedSections.contains(section) {
            selectedSections.remove(section)
        } else {
            selectedSections.insert(section)
        }
    }
}
