import SwiftUI

struct OnboardingSwitchStyle: ToggleStyle {
    func makeBody(configuration: Configuration) -> some View {
        Button {
            withAnimation(.easeOut(duration: 0.15)) { configuration.isOn.toggle() }
        } label: {
            Capsule()
                .fill(configuration.isOn ? MoaMapPrimitiveColors.primary950 : MoaMapPrimitiveColors.primary350)
                .frame(width: 44, height: 24)
                .overlay(alignment: configuration.isOn ? .trailing : .leading) {
                    Circle()
                        .fill(MoaMapPrimitiveColors.white)
                        .frame(width: 18, height: 18)
                        .padding(3)
                }
                .contentShape(MinimumTapArea())
        }
        .buttonStyle(.plain)
        // 직접 그린 모양이라 시스템 스위치로 읽히게 한다.
        .accessibilityRepresentation {
            Toggle(isOn: configuration.$isOn) { configuration.label }
        }
    }
}

#Preview("스위치") {
    @Previewable @State var isOn = true
    Toggle(A11yLabel.inviteToggle, isOn: $isOn)
        .toggleStyle(OnboardingSwitchStyle())
}
