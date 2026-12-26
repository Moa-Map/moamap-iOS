import SwiftUI
import UIKit

// V3 토큰 확인판. Xcode 캔버스에서 시안(Figma Color·Typography 페이지)과 나란히 놓고 보는 용도라
// 앱 화면 어디에서도 쓰지 않는다.

private struct V3Swatch: Identifiable {
    let name: String
    let color: Color
    var id: String { name }

    var hex: String {
        var r: CGFloat = 0, g: CGFloat = 0, b: CGFloat = 0, a: CGFloat = 0
        UIColor(color).getRed(&r, green: &g, blue: &b, alpha: &a)
        let rgb = String(format: "#%02X%02X%02X", Int((r * 255).rounded()), Int((g * 255).rounded()), Int((b * 255).rounded()))
        return a < 1 ? "\(rgb) \(Int((a * 100).rounded()))%" : rgb
    }
}

private struct V3SwatchSection: View {
    let title: String
    let swatches: [V3Swatch]
    @Environment(\.moaV3Colors) private var colors
    @Environment(\.moaV3Typography) private var typography

    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Text(title).moaTextStyle(typography.title3).foregroundStyle(colors.textNormal)
            LazyVGrid(columns: [GridItem(.adaptive(minimum: 96), spacing: 8)], spacing: 12) {
                ForEach(swatches) { swatch in
                    VStack(alignment: .leading, spacing: 4) {
                        RoundedRectangle(cornerRadius: 8)
                            .fill(swatch.color)
                            .frame(height: 48)
                            .overlay(RoundedRectangle(cornerRadius: 8).stroke(colors.lineAlternative))
                        Text(swatch.name).moaTextStyle(typography.caption0).foregroundStyle(colors.textNormal)
                        Text(swatch.hex).moaTextStyle(typography.caption2).foregroundStyle(colors.textAssistive)
                    }
                }
            }
        }
    }
}

private struct V3ColorBoard: View {
    @Environment(\.moaV3Colors) private var colors

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                V3SwatchSection(title: "의미 색", swatches: [
                    V3Swatch(name: "textNormal", color: colors.textNormal),
                    V3Swatch(name: "textAlternative", color: colors.textAlternative),
                    V3Swatch(name: "textAssistive", color: colors.textAssistive),
                    V3Swatch(name: "textDisable", color: colors.textDisable),
                    V3Swatch(name: "textWhite", color: colors.textWhite),
                    V3Swatch(name: "backgroundPrimary", color: colors.backgroundPrimary),
                    V3Swatch(name: "backgroundSecondary", color: colors.backgroundSecondary),
                    V3Swatch(name: "backgroundDim", color: colors.backgroundDim),
                    V3Swatch(name: "statusError", color: colors.statusError),
                    V3Swatch(name: "statusCaution", color: colors.statusCaution),
                    V3Swatch(name: "statusSuccess", color: colors.statusSuccess),
                    V3Swatch(name: "lineNormal", color: colors.lineNormal),
                    V3Swatch(name: "lineAlternative", color: colors.lineAlternative),
                ])
                V3SwatchSection(title: "원색 · 무채색", swatches: [
                    V3Swatch(name: "black", color: MoaMapV3PrimitiveColors.black),
                    V3Swatch(name: "white", color: MoaMapV3PrimitiveColors.white),
                    V3Swatch(name: "primary950", color: MoaMapV3PrimitiveColors.primary950),
                    V3Swatch(name: "primary900", color: MoaMapV3PrimitiveColors.primary900),
                    V3Swatch(name: "primary850", color: MoaMapV3PrimitiveColors.primary850),
                    V3Swatch(name: "primary800", color: MoaMapV3PrimitiveColors.primary800),
                    V3Swatch(name: "primary750", color: MoaMapV3PrimitiveColors.primary750),
                    V3Swatch(name: "primary700", color: MoaMapV3PrimitiveColors.primary700),
                    V3Swatch(name: "primary650", color: MoaMapV3PrimitiveColors.primary650),
                    V3Swatch(name: "primary550", color: MoaMapV3PrimitiveColors.primary550),
                    V3Swatch(name: "primary450", color: MoaMapV3PrimitiveColors.primary450),
                    V3Swatch(name: "primary350", color: MoaMapV3PrimitiveColors.primary350),
                    V3Swatch(name: "primary250", color: MoaMapV3PrimitiveColors.primary250),
                    V3Swatch(name: "primary150", color: MoaMapV3PrimitiveColors.primary150),
                    V3Swatch(name: "primary100", color: MoaMapV3PrimitiveColors.primary100),
                    V3Swatch(name: "primary50", color: MoaMapV3PrimitiveColors.primary50),
                ])
                V3SwatchSection(title: "원색 · 팔레트", swatches: [
                    V3Swatch(name: "coralPink", color: MoaMapV3PrimitiveColors.coralPink),
                    V3Swatch(name: "iceBlue", color: MoaMapV3PrimitiveColors.iceBlue),
                    V3Swatch(name: "lemon", color: MoaMapV3PrimitiveColors.lemon),
                    V3Swatch(name: "mistBlue", color: MoaMapV3PrimitiveColors.mistBlue),
                    V3Swatch(name: "lavender", color: MoaMapV3PrimitiveColors.lavender),
                    V3Swatch(name: "peach", color: MoaMapV3PrimitiveColors.peach),
                    V3Swatch(name: "lime", color: MoaMapV3PrimitiveColors.lime),
                    V3Swatch(name: "mint", color: MoaMapV3PrimitiveColors.mint),
                ])
            }
            .padding(20)
        }
        .background(colors.textWhite)
    }
}

private struct V3TypographyBoard: View {
    @Environment(\.moaV3Colors) private var colors
    @Environment(\.moaV3Typography) private var t

    private var styles: [(String, MoaMapTextStyle)] {
        [
            ("display1", t.display1), ("display2", t.display2),
            ("title1", t.title1), ("title2", t.title2), ("title3", t.title3),
            ("subtitle1", t.subtitle1), ("subtitle2", t.subtitle2), ("subtitle3", t.subtitle3),
            ("body1", t.body1), ("body2", t.body2), ("body3", t.body3), ("body4", t.body4),
            ("button0", t.button0), ("button1", t.button1), ("button2", t.button2),
            ("button3", t.button3), ("button4", t.button4),
            ("caption0", t.caption0), ("caption1", t.caption1), ("caption2", t.caption2),
        ]
    }

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 16) {
                ForEach(styles, id: \.0) { name, style in
                    VStack(alignment: .leading, spacing: 4) {
                        Text("\(name) · \(Int(style.size)) \(style.fontName.replacingOccurrences(of: "Pretendard-", with: "")) · 줄 \(style.lineHeight, specifier: "%.1f") · 자간 \(style.letterSpacing, specifier: "%.2f")")
                            .moaTextStyle(t.caption1)
                            .foregroundStyle(colors.textAssistive)
                        // 줄 높이 상자가 보이도록 배경을 깐다.
                        Text("모아맵 지도 Moa Map 0123\n두 번째 줄")
                            .moaTextStyle(style)
                            .foregroundStyle(colors.textNormal)
                            .background(colors.backgroundSecondary)
                    }
                }
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(20)
        }
        .background(colors.textWhite)
    }
}

#Preview("V3 색") {
    V3ColorBoard()
}

#Preview("V3 타이포") {
    V3TypographyBoard()
}
