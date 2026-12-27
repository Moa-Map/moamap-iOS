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
        .background(colors.backgroundFloating, in: Capsule())
        // 시안은 흐림 10 이지만 SwiftUI 는 흐림 세기를 정할 수 없어 가장 옅은 재질로 대신한다.
        .background(.ultraThinMaterial, in: Capsule())
        .background { shadow }
    }

    /// 바가 비쳐 보이므로 그림자를 바 바깥에만 남긴다. 안쪽까지 깔리면 바가 어두워진다.
    private var shadow: some View {
        Capsule()
            .fill(.black)
            .moaShadow(.floating)
            .overlay { Capsule().blendMode(.destinationOut) }
            .compositingGroup()
            .overlay { Capsule().inset(by: -0.5).stroke(MoaMapShadow.floatingOutline, lineWidth: 1) }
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
