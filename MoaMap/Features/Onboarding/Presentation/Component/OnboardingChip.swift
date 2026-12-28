import SwiftUI

struct OnboardingChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    var body: some View {
        Button(action: action) {
            Text(title)
                .moaTextStyle(typography.body1)
                .foregroundStyle(isSelected ? colors.textWhite : colors.textNormal)
                .padding(.horizontal, 24)
                .padding(.vertical, 10)
                .background {
                    RoundedRectangle(cornerRadius: 24)
                        .fill(isSelected ? MoaMapPrimitiveColors.primary750 : MoaMapPrimitiveColors.white)
                        .moaShadow(.default)
                }
                .contentShape(MinimumTapArea())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

#Preview("칩") {
    HStack(spacing: 12) {
        OnboardingChip(title: "혼자", isSelected: false) {}
        OnboardingChip(title: "친구", isSelected: true) {}
    }
    .padding(20)
    .background(MoaMapPrimitiveColors.backgroundSecondary)
}
