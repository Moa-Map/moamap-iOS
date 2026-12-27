import SwiftUI

/// 알약 모양 공용 버튼. 누를 수 없게 하려면 `.disabled(true)` 를 붙인다.
struct MoaMapButton: View {
    enum Size: CaseIterable {
        case large, medium, small, xSmall

        var height: CGFloat {
            switch self {
            case .large: 54
            case .medium: 44
            case .small: 36
            case .xSmall: 24
            }
        }

        fileprivate var horizontalPadding: CGFloat { self == .xSmall ? 8 : 16 }
        fileprivate var iconSize: CGFloat { self == .xSmall ? 20 : 24 }

        fileprivate func textStyle(_ typography: MoaMapTypography) -> MoaMapTextStyle {
            switch self {
            case .large: typography.button0
            case .medium: typography.button1
            case .small: typography.button2
            case .xSmall: typography.button4
            }
        }
    }

    let title: String
    var icon: ImageResource?
    var size: Size = .large
    /// 켜면 글자 길이 대신 주어진 폭을 채운다.
    var fillsWidth = false
    let action: () -> Void

    @Environment(\.isEnabled) private var isEnabled
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    var body: some View {
        Button(action: action) {
            HStack(spacing: 4) {
                if let icon {
                    Image(icon)
                        .resizable()
                        .frame(width: size.iconSize, height: size.iconSize)
                        .accessibilityHidden(true)
                }
                Text(title)
                    .moaTextStyle(size.textStyle(typography))
                    .lineLimit(1)
            }
            .foregroundStyle(colors.textWhite)
            .padding(.horizontal, size.horizontalPadding)
            .frame(maxWidth: fillsWidth ? .infinity : nil)
            // 글자 크기를 키운 사용자에게서 글자가 잘리지 않도록 최소 높이로 둔다.
            .frame(minHeight: size.height)
            .background {
                // 기본값(.continuous)은 끝이 각져 보여 시안의 반원과 다르다.
                let capsule = Capsule(style: .circular)
                if isEnabled {
                    capsule.fill(MoaMapPrimitiveColors.primary950).moaShadow(.button)
                } else {
                    capsule.fill(MoaMapPrimitiveColors.primary250)
                }
            }
            .contentShape(MinimumTapArea())
        }
        .buttonStyle(NoPressEffectButtonStyle())
    }
}

/// 작은 버튼은 보이는 크기를 그대로 두고 눌리는 영역만 44 까지 넓힌다.
nonisolated struct MinimumTapArea: Shape {
    func path(in rect: CGRect) -> Path {
        Path(rect.insetBy(dx: min(0, (rect.width - 44) / 2), dy: min(0, (rect.height - 44) / 2)))
    }
}

/// 시안에 눌린 모양이 없어 눌러도 그대로 둔다.
private struct NoPressEffectButtonStyle: ButtonStyle {
    func makeBody(configuration: Configuration) -> some View { configuration.label }
}

#Preview("버튼") {
    ScrollView {
        VStack(spacing: 24) {
            ForEach(MoaMapButton.Size.allCases, id: \.self) { size in
                HStack(spacing: 12) {
                    MoaMapButton(title: "버튼", size: size) {}
                    MoaMapButton(title: "버튼", icon: .iconAdd, size: size) {}
                    MoaMapButton(title: "버튼", icon: .iconAdd, size: size) {}.disabled(true)
                }
            }
            MoaMapButton(title: "폭을 채운 버튼", fillsWidth: true) {}
            MoaMapButton(title: "폭을 채운 버튼", fillsWidth: true) {}.disabled(true)
        }
        .padding(20)
    }
}
