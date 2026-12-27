import SwiftUI

/// 화면 아래에 떠 있는 알약 모양 탭 바. 시안은 아이콘만 있어 이름은 VoiceOver 로만 읽는다.
struct MoaMapBottomBar: View {
    @Binding var selection: MainTab
    @Environment(\.moaColors) private var colors

    var body: some View {
        HStack(spacing: 0) {
            ForEach(MainTab.allCases) { tab in
                let selected = tab == selection
                Button {
                    selection = tab
                } label: {
                    Image(tab.iconName)
                        .resizable()
                        .frame(width: 24, height: 24)
                        .foregroundStyle(selected ? colors.textWhite : colors.textNormal)
                        .frame(maxWidth: .infinity)
                        .frame(height: 48)
                        .background(selected ? MoaMapPrimitiveColors.primary950 : .clear, in: Capsule())
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(tab.title)
                .accessibilityAddTraits(selected ? .isSelected : [])
            }
        }
        .padding(4)
        .moaFloatingBackground(in: Capsule())
    }
}

#Preview("하단 탭") {
    @Previewable @State var selection = MainTab.home
    VStack {
        MoaMapBottomBar(selection: $selection)
    }
    .padding(20)
    .frame(maxHeight: .infinity)
    .background(MoaMapPrimitiveColors.backgroundPrimary)
}
