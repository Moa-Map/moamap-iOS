import SwiftUI

struct OnboardingNameField: View {
    @Binding var text: String
    @FocusState.Binding var isFocused: Bool
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    var body: some View {
        HStack(spacing: 8) {
            TextField(
                A11yLabel.mapNameInput,
                text: $text,
                prompt: Text("예) 서촌 카페 지도").foregroundStyle(colors.textDisable)
            )
            .focused($isFocused)
            .submitLabel(.done)
            .moaTextStyle(typography.body3)
            .foregroundStyle(colors.textAlternative)
            .tint(colors.textNormal)
            .accessibilityLabel(A11yLabel.mapNameInput)

            if !text.isEmpty {
                Button {
                    text = ""
                } label: {
                    Image(.iconCancle)
                        .resizable()
                        // 아이콘 파일에 빈 여백이 있어 24 로 그리고 자리는 20 만 쓴다.
                        .frame(width: 24, height: 24)
                        .frame(width: 20, height: 20)
                        .foregroundStyle(MoaMapPrimitiveColors.primary550)
                        .contentShape(MinimumTapArea())
                }
                .buttonStyle(.plain)
                .accessibilityLabel(A11yLabel.clearText)
            }
        }
        .padding(.horizontal, 16)
        .frame(minHeight: 48)
        .background { Capsule().fill(MoaMapPrimitiveColors.white).moaShadow(.default) }
        .contentShape(Capsule())
        .onTapGesture { isFocused = true }
    }
}

#Preview("입력칸") {
    @Previewable @State var text = "서촌 카페 지도"
    @Previewable @FocusState var isFocused: Bool
    OnboardingNameField(text: $text, isFocused: $isFocused)
        .padding(20)
        .background(MoaMapPrimitiveColors.backgroundSecondary)
}
