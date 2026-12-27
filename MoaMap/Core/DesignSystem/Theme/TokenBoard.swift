import SwiftUI
import UIKit

// 토큰 확인판. Xcode 캔버스에서 시안과 나란히 놓고 보는 용도라
// 앱 화면 어디에서도 쓰지 않는다.

private struct Swatch: Identifiable {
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

private struct SwatchSection: View {
    let title: String
    let swatches: [Swatch]
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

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

private struct ColorBoard: View {
    @Environment(\.moaColors) private var colors

    var body: some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 24) {
                SwatchSection(title: "의미 색", swatches: [
                    Swatch(name: "textNormal", color: colors.textNormal),
                    Swatch(name: "textAlternative", color: colors.textAlternative),
                    Swatch(name: "textAssistive", color: colors.textAssistive),
                    Swatch(name: "textDisable", color: colors.textDisable),
                    Swatch(name: "textWhite", color: colors.textWhite),
                    Swatch(name: "backgroundPrimary", color: colors.backgroundPrimary),
                    Swatch(name: "backgroundSecondary", color: colors.backgroundSecondary),
                    Swatch(name: "backgroundDim", color: colors.backgroundDim),
                    Swatch(name: "backgroundFloating", color: colors.backgroundFloating),
                    Swatch(name: "statusError", color: colors.statusError),
                    Swatch(name: "statusCaution", color: colors.statusCaution),
                    Swatch(name: "statusSuccess", color: colors.statusSuccess),
                    Swatch(name: "lineNormal", color: colors.lineNormal),
                    Swatch(name: "lineAlternative", color: colors.lineAlternative),
                ])
                SwatchSection(title: "원색 · 무채색", swatches: [
                    Swatch(name: "black", color: MoaMapPrimitiveColors.black),
                    Swatch(name: "white", color: MoaMapPrimitiveColors.white),
                    Swatch(name: "primary950", color: MoaMapPrimitiveColors.primary950),
                    Swatch(name: "primary900", color: MoaMapPrimitiveColors.primary900),
                    Swatch(name: "primary850", color: MoaMapPrimitiveColors.primary850),
                    Swatch(name: "primary800", color: MoaMapPrimitiveColors.primary800),
                    Swatch(name: "primary750", color: MoaMapPrimitiveColors.primary750),
                    Swatch(name: "primary700", color: MoaMapPrimitiveColors.primary700),
                    Swatch(name: "primary650", color: MoaMapPrimitiveColors.primary650),
                    Swatch(name: "primary550", color: MoaMapPrimitiveColors.primary550),
                    Swatch(name: "primary450", color: MoaMapPrimitiveColors.primary450),
                    Swatch(name: "primary350", color: MoaMapPrimitiveColors.primary350),
                    Swatch(name: "primary250", color: MoaMapPrimitiveColors.primary250),
                    Swatch(name: "primary150", color: MoaMapPrimitiveColors.primary150),
                    Swatch(name: "primary100", color: MoaMapPrimitiveColors.primary100),
                    Swatch(name: "primary50", color: MoaMapPrimitiveColors.primary50),
                ])
                SwatchSection(title: "원색 · 팔레트", swatches: [
                    Swatch(name: "coralPink", color: MoaMapPrimitiveColors.coralPink),
                    Swatch(name: "iceBlue", color: MoaMapPrimitiveColors.iceBlue),
                    Swatch(name: "lemon", color: MoaMapPrimitiveColors.lemon),
                    Swatch(name: "mistBlue", color: MoaMapPrimitiveColors.mistBlue),
                    Swatch(name: "lavender", color: MoaMapPrimitiveColors.lavender),
                    Swatch(name: "peach", color: MoaMapPrimitiveColors.peach),
                    Swatch(name: "lime", color: MoaMapPrimitiveColors.lime),
                    Swatch(name: "mint", color: MoaMapPrimitiveColors.mint),
                ])
            }
            .padding(20)
        }
        .background(colors.textWhite)
    }
}

private struct TypographyBoard: View {
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var t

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

private struct IconBoard: View {
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    private let icons: [(String, ImageResource)] = [
        ("tab-home", .tabHome), ("tab-map", .tabMap), ("tab-log", .tabLog), ("tab-my", .tabMy),
        ("arrow-left", .iconArrowLeft), ("arrow-right", .iconArrowRight),
        ("arrow-top", .iconArrowTop), ("arrow-bottom", .iconArrowBottom),
        ("banner-arrow", .iconBannerArrow), ("arrown-down-calendar", .iconArrownDownCalendar),
        ("add", .iconAdd), ("close", .iconClose), ("cancle", .iconCancle), ("check", .iconCheck),
        ("search", .iconSearch), ("reset", .iconReset), ("duplicate", .iconDuplicate), ("link", .iconLink),
        ("download", .iconDownload), ("menu-horizontal", .iconMenuHorizontal), ("menu-vertical", .iconMenuVertical),
        ("alarm", .iconAlarm), ("setting", .iconSetting), ("info", .iconInfo), ("friends", .iconFriends),
        ("chat", .iconChat), ("ping", .iconPing), ("calendar", .iconCalendar), ("log-list", .iconLogList),
        ("heart-filled", .iconHeartFilled), ("heart-outline", .iconHeartOutline), ("instagram", .iconInstagram),
    ]

    var body: some View {
        ScrollView {
            VStack(spacing: 24) {
                Image(.logoText)
                LazyVGrid(columns: [GridItem(.adaptive(minimum: 80), spacing: 8)], spacing: 16) {
                    ForEach(icons, id: \.0) { name, icon in
                        VStack(spacing: 4) {
                            Image(icon).foregroundStyle(colors.textNormal)
                            Text(name).moaTextStyle(typography.caption2).foregroundStyle(colors.textAssistive)
                        }
                    }
                }
            }
            .padding(20)
        }
        .background(colors.textWhite)
    }
}

private struct EffectBoard: View {
    @Environment(\.moaColors) private var colors
    @Environment(\.moaTypography) private var typography

    var body: some View {
        VStack(spacing: 32) {
            card("모서리 12 · 그림자 default", radius: MoaMapRadius.radius12, shadow: .default)
            card("모서리 16 · 그림자 button", radius: MoaMapRadius.radius16, shadow: .button)
            card("모서리 16 · 그림자 floating", radius: MoaMapRadius.radius16, shadow: .floating)
        }
        .padding(20)
        .frame(maxHeight: .infinity)
        .background(colors.backgroundPrimary)
    }

    private func card(_ title: String, radius: CGFloat, shadow: MoaMapShadow) -> some View {
        Text(title)
            .moaTextStyle(typography.body1)
            .foregroundStyle(colors.textNormal)
            .frame(maxWidth: .infinity, minHeight: 96)
            .background {
                RoundedRectangle(cornerRadius: radius).fill(colors.textWhite).moaShadow(shadow)
            }
    }
}

#Preview("색") {
    ColorBoard()
}

#Preview("타이포") {
    TypographyBoard()
}

#Preview("아이콘") {
    IconBoard()
}

#Preview("모서리·그림자") {
    EffectBoard()
}
