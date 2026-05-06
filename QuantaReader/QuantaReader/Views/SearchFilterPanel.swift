import SwiftUI

struct SearchFilterPanel: View {
    @Binding var query: String
    @Binding var selectedSections: Set<QuantaSection>

    let prompt: String

    private let quantaOrange = Color(red: 1.0, green: 0.525, blue: 0.0)

    var body: some View {
        VStack(spacing: 12) {
            HStack(spacing: 10) {
                Image(systemName: "magnifyingglass")
                    .foregroundStyle(quantaOrange)

                TextField(prompt, text: $query)
                    .textInputAutocapitalization(.never)
                    .autocorrectionDisabled()
                    .foregroundStyle(.primary)
            }
            .padding(.horizontal, 14)
            .padding(.vertical, 11)
            .background(Color.white.opacity(0.92))
            .clipShape(Capsule())

            categoryChips
        }
        .padding(12)
        .background(quantaOrange)
        .clipShape(RoundedRectangle(cornerRadius: 22, style: .continuous))
        .padding(.horizontal)
        .padding(.top, QuantaTheme.searchPanelTopGap)
        .padding(.bottom, QuantaTheme.gapAfterSearchPanel)
    }

    private var categoryChips: some View {
        ScrollView(.horizontal, showsIndicators: false) {
            HStack(spacing: 8) {
                Button {
                    selectedSections.removeAll()
                } label: {
                    chipLabel("All", isSelected: selectedSections.isEmpty)
                }

                ForEach(QuantaSection.searchableSections) { section in
                    Button {
                        toggle(section)
                    } label: {
                        chipLabel(section.shortTitle, isSelected: selectedSections.contains(section))
                    }
                }
            }
        }
    }

    private func chipLabel(_ text: String, isSelected: Bool) -> some View {
        Text(text)
            .font(.caption)
            .fontWeight(.semibold)
            .padding(.horizontal, 12)
            .padding(.vertical, 7)
            .background(isSelected ? Color.black.opacity(0.88) : Color.white.opacity(0.9))
            .foregroundStyle(isSelected ? Color.white : Color.black)
            .clipShape(Capsule())
    }

    private func toggle(_ section: QuantaSection) {
        if selectedSections.contains(section) {
            selectedSections.remove(section)
        } else {
            selectedSections.insert(section)
        }
    }
}
