import SwiftUI

/// 앞에 체크 아이콘이 붙는 한 줄. 줄 전체가 눌린다.
struct MoaMapCheckStyle: ToggleStyle {
    /// 켜면 「모두 동의」처럼 회색 카드로 그린다.
    var isCard = false
    @Environment(\.moaColors) private var colors

    func makeBody(configuration: Configuration) -> some View {
        Button {
            configuration.isOn.toggle()
        } label: {
            HStack(spacing: 12) {
                Image(.iconCheck)
                    .resizable()
                    .frame(width: 28, height: 28)
                    .foregroundStyle(configuration.isOn ? colors.textNormal : colors.textDisable)
                configuration.label
                    .multilineTextAlignment(.leading)
            }
            .padding(.vertical, 12)
            .padding(.horizontal, 16)
            .frame(maxWidth: .infinity, minHeight: isCard ? 60 : nil, alignment: .leading)
            .background {
                if isCard {
                    RoundedRectangle(cornerRadius: MoaMapRadius.radius12)
                        .fill(MoaMapPrimitiveColors.primary150)
                        .moaShadow(.default)
                }
            }
            .contentShape(Rectangle())
        }
        .buttonStyle(.plain)
        // 직접 그린 모양이라 켜짐과 꺼짐이 읽히게 한다.
        .accessibilityRepresentation {
            Toggle(isOn: configuration.$isOn) { configuration.label }
        }
    }
}

#Preview("체크") {
    @Previewable @State var isOn = true
    VStack {
        Toggle("모두 동의", isOn: $isOn).toggleStyle(MoaMapCheckStyle(isCard: true))
        Toggle("항목", isOn: $isOn).toggleStyle(MoaMapCheckStyle())
    }
    .padding(20)
}
