import SwiftUI

struct OnboardingTermDetailView: View {
    let document: TermsDocument
    let onBack: () -> Void
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    private enum Metric {
        static let top: CGFloat = 18
        static let horizontal: CGFloat = 16
        static let subitemInset: CGFloat = 8
    }

    var body: some View {
        OnboardingScaffold(title: document.title, onBack: onBack) {
            EmptyView()
        } content: {
            VStack(alignment: .leading, spacing: 20) {
                Text(document.effectiveDate)
                    .moaTextStyle(typography.caption0)
                    .foregroundStyle(colors.textDisable)
                ForEach(document.sections, id: \.title, content: section)
            }
            .padding(.top, Metric.top)
            .padding(.horizontal, Metric.horizontal)
        } footer: {
            EmptyView()
        }
    }

    private func section(_ section: TermsDocument.Section) -> some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(section.title)
                .moaTextStyle(typography.subtitle2)
                .foregroundStyle(colors.textNormal)
                .accessibilityAddTraits(.isHeader)
            ForEach(Array(section.paragraphs.enumerated()), id: \.offset) { _, paragraph in
                switch paragraph {
                case .text(let text): line(text)
                case .group(let lines): group(lines)
                case .subitems(let lines): group(lines).padding(.horizontal, Metric.subitemInset)
                }
            }
        }
    }

    private func group(_ lines: [String]) -> some View {
        VStack(alignment: .leading, spacing: 4) {
            ForEach(lines, id: \.self, content: line)
        }
    }

    private func line(_ text: String) -> some View {
        Text(text)
            .moaTextStyle(typography.body4)
            .foregroundStyle(colors.textAssistive)
    }
}

#Preview("약관 전문") { OnboardingTermDetailView(document: .privacy) {} }
