import SwiftUI

private let panelLabel = PreviewType.pretendard(14, bold: false)
private let panelCaption = PreviewType.pretendard(12, bold: false)
private let chipCaption = PreviewType.pretendard(10, bold: false)

/// 실기기에서 질감을 바꿔 보는 패널. 화면을 어둡게 덮지 않아서 패널을 연 채로 스크롤하며 비교할 수 있다.
struct TextureControlPanel: View {
    @Bindable var settings: TextureSettings
    let onClose: () -> Void

    var body: some View {
        let enabled = settings.texture != .none
        VStack(alignment: .leading, spacing: 12) {
            HStack(spacing: 0) {
                Text("배경 질감")
                    .moaTextStyle(PreviewType.title3)
                    .foregroundStyle(PreviewColor.textNormal)
                    .frame(maxWidth: .infinity, alignment: .leading)
                textButton("초기화", style: panelCaption, color: PreviewColor.textAssistive) { settings.reset() }
                textButton("닫기", style: panelLabel, color: PreviewColor.textNormal, action: onClose)
            }

            HStack(spacing: 6) {
                ForEach(PaperTexture.allCases) { texture in
                    TextureChip(texture: texture, selected: settings.texture == texture) {
                        settings.select(texture)
                    }
                }
            }

            SliderRow(
                title: "진하기",
                value: "\(Int((settings.opacity * 100).rounded()))%",
                hint: enabled ? "Figma \(Int((settings.texture.figmaOpacity * 100).rounded()))%" : nil,
                enabled: enabled
            ) {
                Slider(value: $settings.opacity, in: 0...1)
            }
            SliderRow(
                title: "입자 크기",
                value: String(format: "%.2fx", settings.scale),
                hint: enabled ? "1x = Figma와 같은 크기" : nil,
                enabled: enabled
            ) {
                Slider(value: $settings.scale, in: 0.25...3)
            }
        }
        .padding(.horizontal, 16)
        .padding(.vertical, 14)
        .background {
            RoundedRectangle(cornerRadius: 20)
                .fill(Color.white.opacity(0xF7 / 255))
                .figmaShadow(Color(previewHex: 0x232D37, opacity: 0x29 / 255), blur: 30, y: 8)
        }
        .padding(.horizontal, 12)
    }

    private func textButton(
        _ title: String,
        style: MoaMapTextStyle,
        color: Color,
        action: @escaping () -> Void
    ) -> some View {
        Button(action: action) {
            Text(title)
                .moaTextStyle(style)
                .foregroundStyle(color)
                .padding(.horizontal, 8)
                .padding(.vertical, 4)
                .contentShape(RoundedRectangle(cornerRadius: 8))
        }
        .buttonStyle(.plain)
    }
}

private struct TextureChip: View {
    let texture: PaperTexture
    let selected: Bool
    let onTap: () -> Void

    var body: some View {
        Button(action: onTap) {
            VStack(spacing: 0) {
                Text(texture.label)
                    .moaTextStyle(panelLabel)
                    .foregroundStyle(selected ? PreviewColor.white : PreviewColor.textNormal)
                Text(texture.description)
                    .moaTextStyle(chipCaption)
                    .foregroundStyle(selected ? PreviewColor.white.opacity(0.7) : PreviewColor.textAssistive)
                    .lineLimit(1)
                    .multilineTextAlignment(.center)
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, 8)
            .padding(.horizontal, 4)
            .background(selected ? PreviewColor.grey950 : PreviewColor.white, in: RoundedRectangle(cornerRadius: 12))
            .overlay {
                RoundedRectangle(cornerRadius: 12)
                    .strokeBorder(selected ? PreviewColor.grey950 : PreviewColor.lineAlternative, lineWidth: 1)
            }
            .contentShape(RoundedRectangle(cornerRadius: 12))
        }
        .buttonStyle(.plain)
    }
}

private struct SliderRow<SliderContent: View>: View {
    let title: String
    let value: String
    let hint: String?
    let enabled: Bool
    @ViewBuilder let slider: () -> SliderContent

    var body: some View {
        VStack(spacing: 0) {
            HStack(alignment: .bottom, spacing: 0) {
                Text(title)
                    .moaTextStyle(panelLabel)
                    .foregroundStyle(enabled ? PreviewColor.textNormal : PreviewColor.textAssistive)
                Spacer(minLength: 0)
                if let hint {
                    Text(hint)
                        .moaTextStyle(panelCaption)
                        .foregroundStyle(PreviewColor.textAssistive)
                        .padding(.trailing, 8)
                }
                Text(value)
                    .moaTextStyle(panelLabel)
                    .foregroundStyle(PreviewColor.textNormal)
            }
            slider()
                .tint(PreviewColor.grey950)
                .disabled(!enabled)
        }
    }
}
