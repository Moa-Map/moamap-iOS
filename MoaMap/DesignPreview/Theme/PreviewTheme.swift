import CoreText
import SwiftUI

/// Figma 변수 (Moa Map v2)
enum PreviewColor {
    static let textNormal = Color(previewHex: 0x0C0D0D)
    static let textAssistive = Color(previewHex: 0x6D7378)
    static let grey950 = Color(previewHex: 0x0C0D0D)
    static let lineNormal = Color(previewHex: 0xF2F2F3)
    static let lineAlternative = Color(previewHex: 0xE4E5E7)
    static let white = Color.white
    static let black = Color.black

    /// 배경 질감 시안의 바탕색 (텍스처 이미지 아래에 깔리는 단색)
    static let paperBase = Color(previewHex: 0xEAECEE)

    static let avatarOrange = Color(previewHex: 0xFF9F1C)
    static let photoLabel = Color(previewHex: 0x595959)
    static let photoPlaceholderGreen = Color(previewHex: 0xEAF7D6)

    static let albumGreen = Color(previewHex: 0xCDE4CE, opacity: 0.4)
    static let albumMint = Color(previewHex: 0xCAF7F5, opacity: 0.4)
    static let albumPink = Color(previewHex: 0xEAAFAB, opacity: 0.4)
}

extension Color {
    init(previewHex hex: UInt32, opacity: Double = 1) {
        self.init(
            .sRGB,
            red: Double((hex >> 16) & 0xFF) / 255,
            green: Double((hex >> 8) & 0xFF) / 255,
            blue: Double(hex & 0xFF) / 255,
            opacity: opacity
        )
    }
}

/// Figma 텍스트 스타일: 줄높이 130%, 자간 -2%
enum PreviewType {
    static let title1 = pretendard(24, bold: true)
    static let title3 = pretendard(18, bold: true)
    static let subtitle2 = pretendard(16, bold: false)
    static let subtitle3 = pretendard(15, bold: false)

    static func pretendard(_ size: CGFloat, bold: Bool) -> MoaMapTextStyle {
        MoaMapTextStyle(
            fontName: bold ? PreviewFont.bold : PreviewFont.semiBold,
            size: size,
            lineHeight: size * 1.3,
            letterSpacing: size * -0.02
        )
    }
}

/// 디자인 확인용 폰트는 Info.plist 대신 실행 중에 등록한다.
enum PreviewFont {
    static let semiBold = "Pretendard-SemiBold"
    static let bold = "Pretendard-Bold"

    static func registerIfNeeded() {
        for name in ["pretendard_semibold", "pretendard_bold"] {
            guard let url = Bundle.main.url(forResource: name, withExtension: "otf") else { continue }
            CTFontManagerRegisterFontsForURL(url as CFURL, .process, nil)
        }
    }
}

extension View {
    /// Figma drop shadow(`x y blur color`). blur 는 CSS 규칙(2σ)이라 반으로 줄여 넘긴다.
    func figmaShadow(_ color: Color, blur: CGFloat, x: CGFloat = 0, y: CGFloat = 0) -> some View {
        shadow(color: color, radius: blur / 2, x: x, y: y)
    }
}
