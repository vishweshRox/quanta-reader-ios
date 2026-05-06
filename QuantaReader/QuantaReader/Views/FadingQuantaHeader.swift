import SwiftUI

struct FadingQuantaHeader: View {
    let title: String
    var showBackButton: Bool = false
    var onBack: (() -> Void)? = nil

    var body: some View {
        GeometryReader { proxy in
            let y = proxy.frame(in: .named("pageScroll")).minY
            let opacity = opacityForHeader(y: y)

            HStack(alignment: .center, spacing: 12) {
                if showBackButton {
                    Button {
                        onBack?()
                    } label: {
                        Image(systemName: "chevron.left")
                            .font(.headline)
                            .foregroundStyle(QuantaTheme.orange)
                            .frame(width: 34, height: 34)
                            .background(QuantaTheme.orange.opacity(0.12))
                            .clipShape(Circle())
                    }
                }

                VStack(alignment: .leading, spacing: 8) {
                    Text(title)
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundStyle(.primary)
                }

                Spacer()
            }
            .padding(.horizontal, 16)
            .padding(.vertical, 12)
            .background(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .fill(QuantaTheme.orange.opacity(0.08))
            )
            .overlay(
                RoundedRectangle(cornerRadius: 24, style: .continuous)
                    .stroke(QuantaTheme.orange.opacity(0.35), lineWidth: 1)
            )
            .padding(.horizontal)
            .opacity(opacity)
        }
        .frame(height: 86)
    }

    private func opacityForHeader(y: CGFloat) -> Double {
        if y >= 0 {
            return 1.0
        }

        let fadeDistance: CGFloat = 85
        let progress = max(0, min(1, 1 + y / fadeDistance))
        return Double(progress)
    }
}
