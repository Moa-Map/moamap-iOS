import SwiftUI

/// 화면 아래에 떠 있는 알약 모양 탭 바. 시안은 아이콘만 있어 이름은 VoiceOver 로만 읽는다.
struct MoaMapV3BottomBar: View {
    @Binding var selection: MainTab
    @Environment(\.moaV3Colors) private var colors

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
                        .background(selected ? MoaMapV3PrimitiveColors.primary950 : .clear, in: Capsule())
                        .contentShape(Capsule())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(tab.title)
                .accessibilityAddTraits(selected ? .isSelected : [])
            }
        }
        .padding(4)
        .background(MoaMapV3PrimitiveColors.white.opacity(0.4), in: Capsule())
        .background(.ultraThinMaterial, in: Capsule())
        .background { shadow }
    }

    /// 바가 비쳐 보이므로 그림자를 바 바깥에만 남긴다. 안쪽까지 깔리면 바가 어두워진다.
    private var shadow: some View {
        Capsule()
            .fill(Color(argb: 0xFF23_2D37))
            .shadow(color: Color(argb: 0x2423_2D37), radius: 15, y: 10)
            .overlay { Capsule().blendMode(.destinationOut) }
            .compositingGroup()
            .overlay { Capsule().inset(by: -0.5).stroke(Color(argb: 0x0A17_1817), lineWidth: 1) }
    }
}

#Preview("V3 하단 탭") {
    @Previewable @State var selection = MainTab.home
    VStack {
        MoaMapV3BottomBar(selection: $selection)
    }
    .padding(20)
    .frame(maxHeight: .infinity)
    .background(MoaMapV3PrimitiveColors.backgroundPrimary)
}
