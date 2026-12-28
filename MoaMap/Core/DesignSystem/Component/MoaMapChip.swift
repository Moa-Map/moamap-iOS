import SwiftUI

struct MoaMapChip: View {
    let title: String
    let isSelected: Bool
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            MoaMapChipLabel(title: title, isSelected: isSelected)
                .contentShape(MinimumTapArea())
        }
        .buttonStyle(.plain)
        .accessibilityAddTraits(isSelected ? .isSelected : [])
    }
}

/// 누를 수 없는 칩. 고른 값을 보여 주기만 할 때 쓴다.
struct MoaMapChipLabel: View {
    let title: String
    let isSelected: Bool
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    var body: some View {
        Text(title)
            .moaTextStyle(typography.body1)
            .foregroundStyle(isSelected ? colors.textWhite : colors.textNormal)
            .padding(.horizontal, 24)
            .padding(.vertical, 10)
            .background {
                RoundedRectangle(cornerRadius: 24, style: .circular)
                    .fill(isSelected ? MoaMapPrimitiveColors.primary750 : MoaMapPrimitiveColors.white)
                    .moaShadow(.default)
            }
    }
}

#Preview("칩") {
    HStack(spacing: 12) {
        MoaMapChip(title: "혼자", isSelected: false) {}
        MoaMapChip(title: "친구", isSelected: true) {}
    }
    .padding(20)
    .background(MoaMapPrimitiveColors.backgroundSecondary)
}
